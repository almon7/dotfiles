local M = {}

local function centre_selection()
  require('telescope.actions.set').select:enhance {
    post = function(prompt)
      if vim.api.nvim_get_current_buf() == prompt then return end
      local entry = require('telescope.actions.state').get_selected_entry()
      if entry and vim.api.nvim_buf_get_name(0) == entry.filename then
        -- Telescope's LSP entries carry one-based quickfix columns.
        vim.api.nvim_win_set_cursor(0, { entry.lnum, entry.value.col - 1 })
        vim.cmd 'normal! zvzz'
      end
    end,
  }
  return true
end

local function pick_locations(list)
  local opts = {
    attach_mappings = centre_selection,
    layout_strategy = 'vertical',
    layout_config = { width = { padding = 0 }, height = { padding = 0 }, preview_cutoff = 20 },
  }
  local conf = require('telescope.config').values
  require('telescope.pickers')
    .new(opts, {
      prompt_title = list.title,
      finder = require('telescope.finders').new_table {
        results = list.items,
        entry_maker = require('telescope.make_entry').gen_from_quickfix(opts),
      },
      previewer = conf.qflist_previewer(opts),
      sorter = conf.generic_sorter(opts),
      push_cursor_on_edit = true,
      push_tagstack_on_edit = true,
    })
    :find()
end

local function locations(method, title)
  return function()
    local win = vim.api.nvim_get_current_win()
    local buf = vim.api.nvim_get_current_buf()
    local file = vim.api.nvim_buf_get_name(buf)
    local cursor = vim.api.nvim_win_get_cursor(win)
    local function on_list(list)
      -- Ignore a late LSP reply if the user has moved since requesting the jump.
      if vim.api.nvim_get_current_win() ~= win or vim.api.nvim_get_current_buf() ~= buf or not vim.deep_equal(vim.api.nvim_win_get_cursor(win), cursor) then
        return
      end
      -- Skip the starting line so grr can jump directly when only one other reference remains.
      if method == 'references' then list.items = vim.tbl_filter(function(item) return item.filename ~= file or item.lnum ~= cursor[1] end, list.items) end
      if #list.items == 0 then
        vim.notify('No ' .. title:lower() .. ' found')
      elseif #list.items == 1 then
        local item = list.items[1]
        -- Quickfix columns are one-based byte offsets, regardless of the server encoding.
        local pos = { line = item.lnum - 1, character = item.col - 1 }
        local uri = item.user_data.uri or item.user_data.targetUri
        local location = { uri = uri, range = { start = pos, ['end'] = pos } }
        if vim.lsp.util.show_document(location, 'utf-8') then vim.cmd 'normal! zz' end
      elseif method == 'declaration' then
        vim.fn.setqflist({}, ' ', list)
        vim.cmd 'botright copen'
      else
        list.title = title
        pick_locations(list)
      end
    end

    if method == 'references' then
      vim.lsp.buf.references(nil, { on_list = on_list })
    else
      vim.lsp.buf[method] { on_list = on_list }
    end
  end
end

function M.attach(buf)
  local function map(key, fn, desc) vim.keymap.set('n', key, fn, { buffer = buf, desc = desc }) end
  map('grd', locations('definition', 'LSP Definitions'), '[G]oto [D]efinition')
  map('gri', locations('implementation', 'LSP Implementations'), '[G]oto [I]mplementation')
  map('grt', locations('type_definition', 'LSP Type Definitions'), '[G]oto [T]ype Definition')
  map('grr', locations('references', 'LSP References'), '[G]oto [R]eferences')
  map('grD', locations('declaration', 'LSP Declarations'), '[G]oto [D]eclaration')
  local builtin = require 'telescope.builtin'
  map('gO', function() builtin.lsp_document_symbols { attach_mappings = centre_selection } end, 'Open Document Symbols')
  map('gW', function() builtin.lsp_dynamic_workspace_symbols { attach_mappings = centre_selection } end, 'Open Workspace Symbols')
end

return M

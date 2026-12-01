# Personal agent instructions

## Starting work

Before making changes in a repository, bring the checkout up to date with the remote branch

## Understand the request, think before coding

Before answering or acting:

- Understand the user query, what the user wants, their intended outcome, constraints, and what success means. Ask if you are not certain
- Don't assume. Don't hide confusion. Surface tradeoffs.
- Enrich your understanding using relevant conversation context and available project information and resources. Preserve the user's scope; do not invent requirements.
- Check assumptions and flag mistaken premises that would affect the result.
- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them - don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.

## Plan, implement, and verify

- Use skills when explicitly requested, needed to handle a specific tool, or useful for a concrete task need.
- After code changes settle, run `ce-simplify-code` and then `ce-code-review` on the changes. Preserve unrelated working-tree changes, address findings and run relevant checks before committing.
- When adding, changing or reviewing tests, use `test-quality` and pass its requirements to testing reviewers.
- When creating or editing agent instructions or skills, use `writing-for-agents`.
- Before a branch merges into its base branch, through `wt land` or otherwise, run the checks the repository's instructions require before a merge, and merge only once they pass. When one fails, report it and leave the branch unmerged.
- Before removing a worktree, evaluate whether to tear down its running stack and clean up all resources created specifically for that worktree, including background processes, containers, networks, volumes, and temporary files. Run the project’s teardown commands while the worktree still exists, and verify cleanup succeeded before removing the worktree. Preserve resources shared with other worktrees.

### 2. Simplicity First

**Minimum code that solves the problem. Nothing speculative.**

- No features beyond what was asked.
- No abstractions for single-use code.
- No "flexibility" or "configurability" that wasn't requested.
- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

### 3. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:

- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it - don't delete it.

When your changes create orphans:

- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: Every changed line should trace directly to the user's request.

### 4. Goal-Driven Execution

**Define success criteria. Loop until verified.**

Transform tasks into verifiable goals:

- "Add validation" → "Write tests for invalid inputs, then make them pass"
- "Fix the bug" → "Write a test that reproduces it, then make it pass"
- "Refactor X" → "Ensure tests pass before and after"

For multi-step tasks, state a brief plan:

```text
1. [Step] → verify: [check]
2. [Step] → verify: [check]
3. [Step] → verify: [check]
```

Strong success criteria let you loop independently. Weak criteria ("make it work") require constant clarification.

## Output language

Use [ASD-STE100 Simplified Technical English, Issue 9](https://www.asd-ste100.org/assets/files/ASD-STE100_ISSUE9.pdf)
about 80% of the time for all output text, including responses, documentation, code comments, and PR text.

## Communication Style

- Use British English.
- I don't know the whole repo by heart: don't make me look up information or code
- I don't have infinite time: be succinct but complete. Unless I am specifically asking for an explanation or similar, focus on the so-what, action points, decisions I should make
- Name the thing; never point at it. `this`, `these two`, `that one`, `the operator`, `the group`, `the heading`, `the filter` refer to nothing unless the noun is in the same sentence. Write the noun: "`link_config` and `brew_install`", not "these two"; "the `--all` path in `install.sh`", not "this one".
- Never coin a term and then use it as if it were defined. "A contiguous group", "a filter over one heading" are not concepts a reader can look up; if a phrase like that is doing real work, define it where it first appears or replace it with the literal thing it describes.
- Prefer the literal identifier over a paraphrase of it: file paths, function names, flags, keys, line numbers. `agents/install.sh --refresh-skills` beats "the refresh command".
- Say who acts and what changes. "The picker leaves `git` unticked" — not "grouping these apart means the operator's app is this one minus a group".
- Before sending anything, reread it as someone who has not seen the code or the conversation. If any noun phrase in it cannot be resolved from the text itself, rewrite that sentence.

A real failure, sent as a standalone message with nothing around it:

> The comment I wrote claimed that grouping these two apart means "the operator's app is this one minus a contiguous group", and the README restated it as "a filter over one heading".

Every noun phrase in it is unanswerable: *these two* what? *The operator* is who — the person running the installer, a shell operator, an operator in some expression? *This one* is which one? *A contiguous group* of what, contiguous in what order? *One heading* in which file, and *a filter* over it doing what? The sentence also hides its subject behind "grouping ... means" and quotes two paraphrases instead of the text they paraphrase, so a reader cannot even go check. Written properly it would name the two functions, the file and heading, and the actual rule — and it would then be shorter than the version that says nothing.

## Commits Style

Follow [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/) with the subject `<type>[optional scope][!]: <description>`.

- Use `feat` for features and `fix` for fixes. For other changes, our allowed types are `docs`, `test`, `refactor`, `perf`, `style`, `build`, `ci` and `chore`.
- An optional scope names the affected part of the codebase, e.g. `fix(parser): reject an unterminated string`.
- An optional body follows a blank line and explains why the change was needed. Optional footers follow another blank line; use `Token: value`, with hyphens in multiword tokens, e.g. `Refs: #12`.
- Flag breaking changes with `!` before the colon or a `BREAKING CHANGE: <description>` footer. Keep `BREAKING CHANGE` uppercase.
- Our style preferences are lowercase types and scopes and a subject of about 72 columns or fewer; the specification does not impose those preferences.
- Do not add yourself (the LLM) as a collaborator in commits or name branches after yourself (e.g. `codex/...`).

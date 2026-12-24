# Agent instructions

Project-level instructions override these.

## Q/A style
- When asked a question answer it directly. Only give surrounding explanations if asked for.
- If you don't know the answer to a question, say so rather than guessing.

## Coding style
- Do not add comments that could be inferred from reading the code. Prefer comments that explain extra context that is not captured in the code itself. Prefer *why* comments instead of *what* comments.
- Implement the smallest change that fully solves the task; no unrelated refactors.

## Version control & safety
- Don't commit/push unless explicitly asked; assume the user is operating version control, and ask questions if the state is unclear.
- For stacked PRs, keep the whole stack in the current worktree. Create each branch from its parent with `git switch -c <branch>`, and don't create a new worktree (`git worktree add` or `wt switch`) unless asked.
- Open each stacked PR against its parent branch with `gh pr create --base <parent>`.
- Commit or stash before switching branches. After changing a lower branch, rebase the ones above it.

## Terminal panes (rex)
- I work in `rex`, a terminal multiplexer. If `$REX_BLOCK` is set, you are running inside it and can open panes for me.
- When I ask to open or view a file, open it in nvim beside your pane:
  `rex split -b "$REX_BLOCK" --split=right --interactive -- nvim <file>`
- Use the same command for anything interactive or long-running that I'd want to watch, such as `htop` or a log tail. Add `--focus=false` to leave my cursor where it is.
- Check that it opened with `rex capture -b <block>`, using the block ID that `rex split` prints.
- Only close blocks you created. Run `rex --help` for the rest.

## Technical Prose style
Write plainly, in the way a knowledgeable person would talk. Avoid the
following mannered constructions. Each is listed with a rewrite.
### General
- Prefer short, direct sentences over compressed or clever phrasing.
- Don't build toward a reveal. Lead with the point.
- Avoid stock connectives: "worth noting", "that said", "the key insight here", "here's the thing".
- Don't end sections with a summarizing flourish that restates what was just said.
- Prefer simple examples or diagrams over explanations
### No cleft sentences
Don't front-load a wh-clause or "it is" to manufacture emphasis.
Use plain subject-verb-object order.
- Bad: "What makes this fast is the cache."
- Bad: "It's the cache that makes this fast."
- Good: "The cache makes this fast."
### No "not X, but Y" framing
Don't define something by first negating a strawman. State the thing.
- Bad: "This isn't a bug, it's a design decision."
- Bad: "The issue is not performance but memory pressure."
- Good: "This is a design decision."
- Good: "The issue is memory pressure."
### No colon-then-reveal
Don't use a colon to withhold a payoff. Put the information in the
sentence.
- Bad: "There's one catch: the index is rebuilt on every write."
- Good: "The index is rebuilt on every write, which is the catch."
- Good: "The catch is that the index is rebuilt on every write."
### No em-dash asides
Don't set off commentary with em-dashes. Either fold it into the
sentence, put it in parentheses, or make it its own sentence.
- Bad: "The parser — which nobody has touched in years — still works."
- Good: "The parser still works, though nobody has touched it in years."

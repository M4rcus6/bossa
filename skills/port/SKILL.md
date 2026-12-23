---
name: port
description: "Turn a proved result into code and tests that the project would accept, by its own rules. Use for /port, or to prepare a patch for an open source project."
disable-model-invocation: true
---

# Port

The project gets its own language, its own style, and the smallest change that is worth having. The proof stays behind, so the port has to earn its trust by tests.

Start with the checklist in `setup.md`. Update `upstream/` to the current main branch, and run its tests again before you change anything.

## Find the smallest change worth having

Write the port however suits the project. Before you settle, compare it with the smallest change that could help, even one of two lines, by size and score. Prefer the smaller one, unless the gain clearly pays for the rest. Keep the numbers, because a reviewer will ask.

## Keep the behavior

The contract may leave free what users of the original rely on, such as errors, order, duplicates or memory. Find everything that a caller could notice. Keep all of it, or list each difference for the pull request.

## Earn the trust

Test in whatever way fits, until you can show all of these on the final code:

- **It agrees with the original** on a large number of random inputs, invalid ones too.
- **The project's own tests cover it.** Plant bugs in the port, and see those tests catch them. New tests also pass on the untouched code, unless they show a bug that the change fixes.
- **It is still faster** than the current main branch, with the project's own flags, and you know where it is slower.
- **A reviewer can check the speed,** by the project's own means if it has any.

Any edit after this means showing it all again.

## Finish the checklist

Give every row a result, with the command that shows it. "Not tested" is allowed only where `setup.md` already says "cannot", and it goes in the pull request. Don't call the patch ready while a row is empty.

Run the **interrogate** skill on the patch, or attack it yourself, and fix what holds up.

## Leaves

`port/`, with the patches against a named commit, tests first and then the change. What you tested with, and the commands to rerun it. The checklist in `setup.md`, filled in. Commit in your own repository only.

Next is **pr**.

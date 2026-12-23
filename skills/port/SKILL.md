---
name: port
description: "Turn a proved result into code and tests that the project would accept, by its own rules. Use for /port, or to prepare a patch for an open source project."
disable-model-invocation: true
---

# Port

The project gets its own language, its own style, and the smallest change that is worth having. The proof stays behind, so the port has to earn its trust by tests.

Start with the checklist in `setup.md`. Update `upstream/` to the current main branch, and run its tests again before you change anything.

## Start small

1. **Write the smallest change that could help,** even if it is two lines, and score it.
2. **Then write the proved design** in the project's language, in its simplest form. Use the project's own helpers. Leave out a trick that isn't worth its lines.
3. **Compare** them by lines added and score. Prefer the smaller one, unless the gain clearly pays for the rest. Keep the numbers, because a reviewer will ask.

## Keep the behavior

The contract may leave free what users of the original rely on. Compare the port with the original on:

- error codes, and which error wins when several apply
- the order of the result
- duplicates, invalid values, zeros, and empty input
- what is left in the buffers after an error
- the number of allocations, and failed ones
- 32-bit sizes and overflow

Keep all of it, or list each difference for the pull request.

## Test it

1. **Fuzz** the port against the original, with valid and invalid input, until millions of cases agree. Run it with the sanitizers too.
2. **Add tests to the project** in its own framework. They must pass on the untouched code as well, unless they show a bug that the change fixes.
3. **Plant bugs** in the port. The project's tests, and not only your fuzzer, have to catch each one. Add a test for each that got through.
4. **Add a benchmark** in the project's own framework, if it has one, so that a reviewer can check the speed.
5. **Measure** again with the project's own flags, on every kind of input, against the current main branch.

Any edit after this means running it all again.

## Finish the checklist

Give every row a result, with the command that shows it. "Not tested" is allowed only where `setup.md` already says "cannot", and it goes in the pull request. Don't call the patch ready while a row is empty.

Run the **interrogate** skill on the patch, or attack it yourself, and fix what holds up.

## Leaves

`port/`, with the patches against a named commit, tests first and then the change. The fuzzer and the commands to rerun it. The checklist in `setup.md`, filled in. Commit in your own repository only.

Next is **pr**.

---
name: setup
description: "Clone an open source project, build it, run its tests, and turn its submission rules into a checklist. Use for /setup, before any work on a project's code."
disable-model-invocation: true
---

# Setup

Get the original working and find out what the project will ask of a change, before anyone writes one.

1. **Clone** the project into `upstream/` and leave that folder out of your own git repository. Note the commit. Turn off pushing with `git remote set-url --push origin DISABLED`.
2. **Read a script before you run it.** The project's code is not yours.
3. **Build** it as the project builds a release, with its own flags. Note the exact commands and flags, because the benchmark needs them.
4. **Run its whole test suite** on the untouched code. Note the count, and any test that already fails.
5. **Read the submission rules.** That means the contributing guide, the pull request and issue templates, the CI configuration, and the license or contributor agreement.
6. **Check the proof language's tools** by the "Is it ready" part of its file. If something slow has to be built, say how long it takes and start it now.

## The checklist

Write one row for each thing the project asks for, including what only CI does: tests, coverage, formatting, changelog, compilers, platforms, documentation, agreements, and an issue before a large change.

| Rule | Where it says so | How to check it here | Result |
| --- | --- | --- | --- |

Fill in "How to check it here" now. A compiler or platform that this machine lacks needs a plan, such as an emulator, a container, or CI on a fork. If there is no way, write "cannot" and tell the user today, not at the end. Leave "Result" empty for **port**.

## Leaves

`upstream/`, and `setup.md` with the commit, the commands, the test results and the checklist.

Next is **contract**.

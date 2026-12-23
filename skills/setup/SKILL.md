---
name: setup
description: "Clone an open source project, build it, run its tests, and turn its submission rules into a checklist. Use for /setup, before any work on a project's code."
disable-model-invocation: true
---

# Setup

Get the original working and find out what the project will ask of a change, before anyone writes one.

- **Clone** the project into `upstream/`, keep that folder out of your own commits, and note which commit you cloned. Turn off pushing with `git remote set-url --push origin DISABLED`.
- **Build it as the project builds a release.** Note the commands and flags, because the benchmark needs them. Read a script before you run it.
- **Run its whole test suite** on the untouched code, and note what already fails.
- **Find every rule for a change,** wherever the project keeps them. What only CI checks counts too.
- **Check the proof language's tools** by the "Is it ready" part of its file. If one is missing, tell the user now. Don't install it yourself.

## The checklist

Write one row for each thing that the project asks for: where it says so, how to check it here, and an empty place for the result, which **port** fills in.

Settle how to check each one now. If this machine lacks a compiler or a platform, find another way. If there is none, write "cannot" and tell the user today, not at the end.

## Leaves

`upstream/`, and `setup.md` with the commit, the commands, the test results and the checklist.

Next is **contract**.

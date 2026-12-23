---
name: bossa
description: "Pick the right skill for improving an open source project with a proof and a benchmark, and carry on from where the last session stopped. Use for /bossa, or when a project's CLAUDE.md names it."
---

# Bossa

In Claude Code, read [the Claude Code adapter](../../docs/harness/claude-code.md) once per session before you follow this skill. It maps the Cursor names in the copied skills to Claude Code.

Restate the goal in one line. Pick the skill below, read `../<name>/SKILL.md` and follow it. When it ends, go on to the next step of the path, unless the user asked for only one.

## Pick

| The user wants | Skill |
| --- | --- |
| Something worth improving in a repo | **search** |
| A project cloned, built and tested | **setup** |
| To say what must stay true | **contract** |
| To score it against the original | **benchmark** |
| It faster or smaller, and proved | **solve** |
| Code that the project would accept | **port** |
| The issue and the pull request | **pr** |
| A task made deeper | **sharpen** |
| The expert words for it | **reframe** |
| A structure before the code | **architect** |
| A change or a design attacked | **interrogate** |
| A log of every decision | **show-me-your-work** |
| How it works, why it is so, or to really get it | **how**, **why**, **teach** |
| Docs, or any text for other people | **technical-writing** |

If they named a function in a repo and no step, start at **setup**. If nothing fits, do the task without a skill and say so.

## The work folder

Each step leaves files, and the next one starts from them. Work in the current folder, unless it is the project's own clone. Make it a git repository of its own.

| Step | Leaves | It is finished when |
| --- | --- | --- |
| **search** | `search.md` | the user or you picked a function from it |
| **setup** | `upstream/`, `setup.md` | the project's own tests ran |
| **contract** | `contract.md`, and the contract in the proof language | the tag `contract-approved` exists |
| **benchmark** | `bench/` | the tag `benchmark-frozen` exists |
| **solve** | `CLAUDE.md`, `decisions.tsv`, the proved code | the tag `proven-best` exists, and the time is up |
| **port** | `port/` | every row of the checklist in `setup.md` has a result |
| **pr** | `submission/` | the user said yes, and the links are recorded |

To resume, look at which of these exist and start at the first unfinished step. Trust the files and tags over a summary.

## Rules for every step

- **Stop for two things only.** The user approves the contract. The user says yes before anything is public, such as a push, a fork, an issue, a pull request or a comment. Decide everything else, prototype what a run can settle, and show the options at the end.
- **Say what is proved and what is only tested.** The proof covers the proved code. It does not cover a port of it to another language.
- **Never change what judges you.** After its tag, the contract and `bench/` stay as they are. If one is wrong, stop and say so.
- **Check a general claim before you write it.** "All", "always" and "same" need a run or an argument that covers every case.
- **Leave personal details out** of commits, requests and public text.

## The proof language

It is Rattle for now. Everything about it is in [proof-languages/rattle.md](../../proof-languages/rattle.md). Read that file, and call the skills that it names, before **contract** or **solve**, and whenever a step says "the proof language". To add another, write a file with the same headings.

## Principles

Read a principle in full before you apply it. Each is the skill `principle-<name>`.

- **laziness-protocol** for the size of a change.
- **build-the-lever** for a check or an edit you would otherwise do by hand.
- **sequence-verifiable-units** for work in several steps.
- **attack-the-premise** when two fixes failed for the same reason.
- **explain-the-number** for a number you measured.
- **prove-it-works** before you say that something is done.
- **never-block-on-the-human** when you want to ask about something you can undo.

## Subagents

Follow the user's own rules on when to spawn agents. Where a skill asks for one and those rules forbid it, do the work yourself and say so.

Give each a narrow task, the paths it needs, its own folder to write in, and the bar it has to meet. Use the model that the skill or the user's model rule names, at the lowest effort that the job needs, and never above `xhigh`. Review what comes back, and rerun its checks yourself.

## The reply

Lead with what changed for the user. Use short sentences, and apply the **unslop** skill. Mark each claim as measured, inferred or a guess. Report a failure plainly. End with the next step.

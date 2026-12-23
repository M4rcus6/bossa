---
name: solve
description: "Prototype freely, prove only the candidates, and improve the score until the time is up. Use for /solve, once the contract is approved and the benchmark is frozen."
disable-model-invocation: true
---

# Solve

In Claude Code, read [the Claude Code adapter](../../docs/harness/claude-code.md) once per session before you follow this skill. It maps the Cursor names in the copied skills to Claude Code.

You own the score and the honesty of it. The contract and `bench/` are fixed, and everything else is yours.

## Start

1. Check that the tags `contract-approved` and `benchmark-frozen` exist. If one is missing, go back to that step.
2. If there is no `CLAUDE.md`, copy [claude.md](../../claude.md) to it. Fill in `FUNCTION`, `HOURS` and `RATTLE`, which is the folder of Rattle's repository, correct the paths, and list by path what must not change. With no time given, use 1 hour, and say so. If there is one already, update its time and add what the user asks for now. Commit it.
3. Read [the proof language's file](../../proof-languages/rattle.md), and call the skills it names.
4. Note the time with `date`. Read the clock at each turn of the loop, and don't guess it.
5. Open `decisions.tsv` with the **show-me-your-work** skill. Read it before each attempt, and don't repeat one that failed.

## Loop

1. **Find the limit.** Profile the best version, and name what bounds it. Each attempt starts from a reason, such as "each lookup divides, so use a mask".
2. **Prototype** in whatever is quickest, without a proof. Change one thing. Settle the design here, because a change of design after the proof means proving it again.
3. **Test** it against the original on random and odd inputs. Then score it.
4. **Decide.** It is a candidate if every test passes and it beats the best proven score by more than the noise. Otherwise drop it, and log why.
5. **Prove** the candidate, by the proof language's file. Independent lemmas can go to parallel subagents, each in its own folder.
6. **Accept** it when the proof language's gate passes, the contract and `bench/` have not changed since their tags, and the score of the library built from the proved code still wins. Commit, and move the tag with `git tag -f proven-best`.

Get a simple version proved early. A plain proven version is worth more than a fast one without a proof.

After several rejects in a row, change the kind of idea: the algorithm, the data layout, allocation, branches, then the instructions. If two fail for the same reason, use the **attack-the-premise** principle skill.

Keep enough time for a full build, a last score and a commit.

## Before you stop

- **Look for inputs where you lose.** Search the sizes, shapes and orders outside the benchmark. Fix what is cheap, and list the rest.
- **Plant bugs** in the code, and see the proof fail on each.
- **Try to disprove the score,** by that part of the **benchmark** skill.

## Leaves

The best proven version at `proven-best`, `CLAUDE.md`, and `decisions.tsv`. Report the first and last score with their ranges, what was kept and dropped, where it loses, what the proof covers and leaves out, and the best idea you didn't try.

Next is **port**.

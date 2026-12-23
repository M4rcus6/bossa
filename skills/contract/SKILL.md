---
name: contract
description: "Turn the user's words into a contract in the proof language, try to cheat it, and get it approved. Use for /contract, or when somebody says what a function must always do."
disable-model-invocation: true
---

# Contract

In Claude Code, read [the Claude Code adapter](../../docs/harness/claude-code.md) once per session before you follow this skill. It maps the Cursor names in the copied skills to Claude Code.

The proof only shows that the code meets the contract. If the contract is wrong, the proof is worthless. So this is the step where the user decides.

Do not implement anything here. Read [the proof language's file](../../proof-languages/rattle.md) and call the skills it names before you write.

## Write

1. **Say the promise in plain words,** from what the user told you. Use the original's documentation and code to fill the gaps.
2. **Run the original on odd inputs:** empty, one item, duplicates, invalid values, mixed kinds, the largest sizes. Note where it breaks the promise. Those are findings, so report them and don't bend the contract to fit.
3. **Write two to four rival contracts** that differ in something real, such as what input they accept, what order they promise, or how they treat errors. State what the result is, not how to compute it. Follow the proof language's file.
4. **Check each one** with the proof language's tools, as far as they go without an implementation.

## Cheat

For each contract, act as a lazy or hostile programmer. Look for a wrong program that still meets it:

- return nothing, the input unchanged, or a constant
- drop, repeat or reorder items
- be right only on the inputs that a test would try
- use an input that `requires` lets in and that makes the promise empty
- stop early, crash, or never finish

Then feed the contract real answers from the original, and the same answers with a mistake planted in each. It has to accept the first and refuse the second. A contract that never refused anything is untested.

Fix the contract for every cheat that works, and try again.

## Get it approved

Show the user the rivals in one table: what each promises in plain words, what input it accepts, and what it costs to prove. Recommend one. Say what it leaves free, and where the original differs from it. Then stop and wait for a yes.

After the yes, keep the chosen contract, move the others to `archive/`, commit, and run `git tag contract-approved`. From then on, nobody edits the contract or its specs. If a later step finds that it is wrong, come back here for a new approval.

## Leaves

The contract in the proof language, with an empty body. `contract.md`, with the promise in plain words, what the user approved and when, each cheat and what refused it, and the findings about the original.

Next is **benchmark**.

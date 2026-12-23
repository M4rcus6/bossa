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

- **Start from the user's words.** Say the promise plainly, and fill the gaps from the original's documentation and code.
- **Learn what the original really does,** above all on odd input. Where it breaks the promise, report a finding, and don't bend the contract to fit.
- **Offer a real choice.** Write rival contracts that differ in something the user would care about. State what the result is, not how to compute it.
- **Check them** with the proof language's tools, as far as they go without an implementation.

## Cheat

Act as a lazy or hostile programmer, and look for a wrong program that still meets each contract. Try whatever could work. Fix the contract for every cheat that does, and try again.

Then show that it can tell right from wrong. It has to accept real answers from the original, and refuse the same answers with a mistake planted in them. A contract that never refused anything is untested.

## Get it approved

Show the user the rivals side by side, in plain words: what each promises, what input it accepts, and what it costs to prove. Recommend one. Say what it leaves free, and where the original differs from it. Then stop and wait for a yes.

After the yes, keep the chosen contract, move the others to `archive/`, commit, and run `git tag contract-approved`. From then on, nobody edits the contract or its specs. If a later step finds that it is wrong, come back here for a new approval.

## Leaves

The contract in the proof language, with an empty body. `contract.md`, with the promise in plain words, what the user approved and when, each cheat and what refused it, and the findings about the original.

Next is **benchmark**.

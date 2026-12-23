---
name: search
description: "Given a repo, find the functions worth proving and benchmarking, or say that there are none. Use for /search, \"what could I improve here\" or \"is this repo promising\"."
disable-model-invocation: true
---

# Search

Find functions where a proof and a better score are both within reach, in a project that would take the change.

## The project

Find out whether it would take the change before you go deep into the code, and stop early if the answer is no. Look at what happened to pull requests from outside, what the project says it wants, and whether somebody is already working on it. Give the evidence, not an impression.

## The functions

Look anywhere and in any way you like. A good one has all four:

- **A claim you can state in a sentence or two,** without describing the algorithm.
- **Room to improve,** measured and not guessed from the code.
- **Users who would notice.**
- **A size you can prove.**

Report wrong answers that you find on the way. They are worth something even without a faster version.

## Leaves

`search.md`, with a short list, best first, and the project's answer on outside changes at the top. For each function, say what the claim is, what you measured, who would notice, what could make it fail, and where it is.

Recommend one. "Nothing here is worth it" is a valid result.

Next is **setup**.

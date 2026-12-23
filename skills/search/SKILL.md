---
name: search
description: "Given a repo, find the functions worth proving and benchmarking, or say that there are none. Use for /search, \"what could I improve here\" or \"is this repo promising\"."
disable-model-invocation: true
---

# Search

Find functions where a proof and a better score are both within reach, in a project that would take the change.

## The project first

Check these before you read code, and stop early if the answer is no.

- **Does it merge pull requests from outside?** Read the latest ones that were merged, and those closed without a review. Name the numbers. A change of the same kind that nobody reviewed is a bad sign.
- **Does it want this kind of change?** Look in the contributing guide, the issues and past discussions for what it says on speed, size, dependencies and generated code.
- **Is somebody already on it?** Search the open pull requests and issues for each function you consider.

## Then the functions

A good one has all four:

1. **A claim you can state in a sentence or two,** without describing the algorithm. Pure functions on numbers, lists and bytes are the best.
2. **Room to improve.** Find the reason in the code, such as repeated work, a weak hash, an allocation for each item, or a slow case that depends on size. Then time it on two or three inputs, with one chosen to be bad. A guess from reading is not enough.
3. **Users who would notice.** Find real callers, or an issue about it.
4. **A size you can prove.** It is small, with few calls to the rest of the project, and no threads or IO.

Look for wrong answers on odd inputs as you go. They are worth reporting even without a faster version.

## Leaves

`search.md`, with five functions at most, best first. For each, give the claim in one sentence, the measured room to improve, who would notice, what could make it fail, and the file and line. Put the project's answer on outside pull requests at the top, with its evidence.

Recommend one. "Nothing here is worth it" is a valid result.

Next is **setup**.

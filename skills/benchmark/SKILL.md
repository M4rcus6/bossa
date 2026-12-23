---
name: benchmark
description: "Build one command that scores an implementation against the original, then try to disprove the score. Use for /benchmark, or when a claim such as \"14x faster\" needs checking."
disable-model-invocation: true
---

# Benchmark

One command gives one number. The original is 1.00, and lower is better.

Read the **benchmark-checklist** skill first, and answer its questions about this benchmark before you freeze it.

## Build it

1. **Choose what to measure.** Start from how the function is really used, and from what the user cares about. Time the original on different inputs to learn what moves the number, and look for its bad cases. Keep what matters for this function.
2. **Turn it into one score.** How is up to you. No single case may decide it unless the user wants that. Where it rests on a judgment, such as how much a case counts, say what you assumed and make it easy for the user to change.
3. **Build the original with its own release flags,** from `setup.md`. Build the other side for the same processor and at the same level.
4. **Check every answer** against the original's, outside the timed part. A wrong answer or an error stops the run.
5. **Time a second copy of the original** as if it were a rival. How far it is from 1.00 is the noise.

`bench/run.sh WORKDIR score NAME=PATH` prints the score, its range and the noise. It also shows what the score hides, such as a case where the rival is slower. Aim for about a minute, over several fresh processes.

## Try to disprove it

- **Give it a fake.** Score a copy of the original that fixes one bad case only. If that alone gives a good score, that case counts too much.
- **Give it a slower copy.** The score has to notice.
- **Go outside it.** Try sizes, shapes and call patterns that the benchmark leaves out, such as one tiny call. Keep a list of those where the score would mislead.
- **Look at the build.** Rebuild the original with better flags, and see how much of the gap is left.

Do the last two again on every score that you are about to report. Give the range over inputs next to the score, never the score alone.

## Leaves

`bench/`, with `run.sh`, and a README that says what the score means, what it assumes, and which inputs could mislead it. Commit, then run `git tag benchmark-frozen`.

Next is **solve**.

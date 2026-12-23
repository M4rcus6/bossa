---
name: benchmark
description: "Build one command that scores an implementation against the original, then try to disprove the score. Use for /benchmark, or when a claim such as \"14x faster\" needs checking."
disable-model-invocation: true
---

# Benchmark

One command gives one number. The original is 1.00, and lower is better.

Read the **benchmark-checklist** skill first, and answer its questions about this benchmark before you freeze it.

## Build it

1. **List the kinds of input** that move the time or size. Time the original on small and large, sorted and shuffled, dense and sparse, best and worst case, and sizes at and next to powers of 2. Keep the kinds that behave differently.
2. **Give each a weight** for how much real use it stands for, in a file that the user can edit. Let no single input have more than 20%. The weights are a judgment, so say what you assumed.
3. **Combine the ratios** to the original with a weighted geometric mean, so that a slow input doesn't count more for being slow.
4. **Build the original with its own release flags,** from `setup.md`. Build the other side for the same processor and at the same level.
5. **Check every answer** against the original's, outside the timed part. A wrong answer or an error stops the run.
6. **Time a second copy of the original** as if it were a rival. How far it is from 1.00 is the noise.

`bench/run.sh WORKDIR score NAME=PATH` prints the score, the range, the noise, the score without the input that moves it most, and a warning for each input where the rival is slower. Aim for about a minute, over several fresh processes.

## Try to disprove it

- **Give it a fake.** Score a copy of the original that fixes one bad case only. If that alone gives a good score, the weights are off.
- **Give it a slower copy.** The score has to notice.
- **Go outside it.** Try sizes, shapes and call patterns that the benchmark leaves out, such as one tiny call. Keep a list of those where the score would mislead.
- **Look at the build.** Rebuild the original with better flags, and see how much of the gap is left.

Do the last two again on every score that you are about to report. Give the range over inputs next to the score, never the score alone.

## Leaves

`bench/`, with `run.sh`, the weights, and a README that says what the score means, what it assumes, and which inputs could mislead it. Commit, then run `git tag benchmark-frozen`.

Next is **solve**.

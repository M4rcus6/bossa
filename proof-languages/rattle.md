# Rattle

This is the only file that knows about Rattle. The skills refer to it as "the proof language". Another language needs a file with the same headings.

## Call its skills

Rattle has two official skills. They teach the language, and this file only adds what a project here needs. Call them with the `Skill` tool, before you write a line of Rattle or AnTT:

| Step | Call |
| --- | --- |
| **contract** | `rattle` and `antt` |
| **solve** | `rattle`, and then its `references/large.md` before any fast code. `antt` for the first proof. |
| A message you don't understand | Search `references/errors.md` of the `rattle` skill |
| A lemma you need | Search `references/lemmas.md` of the `rattle` skill, before you prove it |

If the `Skill` tool doesn't list them, read `skills/rattle/SKILL.md` and `skills/antt/SKILL.md` in Rattle's repository. A subagent that writes proofs has to call them too, so say it in its brief. Where this file and those skills disagree, they win.

## Is it ready

- Building Rattle takes four to six hours on 12 cores, and its README asks for 32 GiB of memory. It can be silent for an hour. Start it during **setup**.
- It is ready once `rattle/build/rattle` exists in Rattle's repository. The proof checker, `rattle/build/cargo/release/antt`, comes much earlier, and is enough for **contract**.
- The first `bazel build` in a project also proves the standard library, which takes minutes. Do it before you start the clock.

## A contract

It is the clauses on a function in `src/lib.rt`, with its definitions in `specs/`. Until **solve**, the body is `todo!()`. Mark the function `#[total]`, so that it can't panic or run forever.

**Test it with `antt` alone,** in a scratch project outside the crate:

1. Copy the mounts and extensions of `rattle/logic/generated/antt-project.json`, with whole paths. Add `RattleGenerated` as a mount for that folder.
2. Copy `specs/` in, and write each clause as a definition.
3. State what the original returned as an equation, such as `below 5 [ 3, 9, 4 ] ≡ [ 3, 4 ]`, proved by `refl`. Then plant a mistake in the answer, and see it refused.
4. Run `antt check src` and read its warnings. A misspelled constructor in a pattern matches everything. `antt` warns about that and still exits with 0, and a Rattle build doesn't show the warning.

Then go through "Contracts that mislead" in `rattle/docs/THREAT_MODEL_DETAILS.md`, one line at a time.

After approval, `specs/` is closed. If the code needs more definitions for its own helpers, put them in a second crate with its own `specs/`.

## The gate

A version is proved when all of these hold:

1. **The build passes.** `bazel build` exits with 0 for the crate and every crate of yours below it. Go by the exit status. After a failed build, the files of the last good one are still there, and it is easy to score those by mistake.
2. **Nothing is skipped.** Run `grep -rnE 'proved|axioms' --include=BUILD.bazel .` and account for every line. Only the wrapper for C may have `proved = False`.
3. **The contract is the approved one.** `git diff --exit-code contract-approved -- PACKAGE/specs` is empty. In `src/lib.rt`, these are as they were: the clauses, the marks such as `#[total]`, the `ghost` imports, and each type or constant that a clause names. Changing a constant changes the contract.
4. **A whole program passes.** A library's build leaves some assumptions unchecked, and only a program's verdict checks them. Keep a small proved `rattle_binary` that calls the function, and build it too.
5. **Planted bugs are refused,** at a goal about the result. A syntax error, or a tactic or `antt` at its limit, doesn't count as a refusal.

## Calling it from the benchmark

Export the function from a small crate of its own, as an `extern "C" fn` with `#[unsafe(no_mangle)]`. Rattle can't prove code that a foreign program calls, so this crate needs `proved = False`. Keep it to converting the arguments and one call. `rattle/compiler/backend/abi/ffi/README.md` says how to link it.

## What the proof covers

It covers the crates that pass the gate, for input that meets `requires`. It leaves out:

- the wrapper for C, and whether its caller keeps to `requires`
- the specialized code that `whole_program` makes for that wrapper
- speed, and running out of stack or memory
- any port to another language, which is most often what the project gets
- Rattle's own trusted parts, listed in `rattle/docs/THREAT_MODEL.md`

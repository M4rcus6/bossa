<img src=".claude-plugin/icon.png" alt="Bossa logo: a beach below a green mountain" width="160">

# Bossa

Skills for Claude Code that take an open source project from "this could be better" to a pull request, with a proof and a benchmark.

You approve a contract that says what the code must do. Claude then makes the code faster in any way it likes, and a proof checker refuses every version that breaks the contract. The result is ported to the project's own language and tested against the original.

**The proof covers the version in the proof language, not the port.** The port is tested, and the pull request has to say so.

**This is an early version.** The method comes from one real run, [a pull request to H3](https://github.com/uber/h3/pull/1379), which was done before the pack existed. No project has gone through the whole pack yet.

## Install

You need Linux on x86-64, git, `gh`, and a working [Rattle](https://github.com/anthropics/rattle) with its `rattle` and `antt` skills. Then install the pack:

```sh
claude plugin install bossa --marketplace M4rcus6/bossa
```

This needs Claude Code 2.1.275 or later. To try your own changes to the pack, load it from its folder instead, with `claude --plugin-dir /path/to/this/folder`.

## Use it

Make an empty folder for the work, and start Claude there. You take each step with its own command:

| Step | Type | You get |
| --- | --- | --- |
| 1 | `/bossa:search uber/h3` | A short list of functions worth improving |
| 2 | `/bossa:setup uber/h3 at v4.6.0` | The project built and tested, and a checklist of its rules |
| 3 | `/bossa:contract compactCells replaces each full set of sibling cells by their parent` | Rival contracts that Claude tried to cheat, for you to choose from |
| 4 | `/bossa:benchmark mostly used for filling areas on a map` | One score against the original, and what could mislead it |
| 5 | `/bossa:solve for 1 hour` | The fastest version that has a proof |
| 6 | `/bossa:port` | Code and tests in the project's own language |
| 7 | `/bossa:pr` | A draft issue and pull request |

After each step, read what it left. Ask questions, or have it changed, and then type the next command. If you already know the function, skip step 1.

Claude always waits for your approval of the contract, and for your yes before anything is public.

**[The tutorial](docs/tutorial.md)** goes through all seven steps on a real function, with the results and the questions worth asking.

### Or let Claude pick

`/bossa:bossa` picks the right skill for what you type, and goes from step to step by itself:

```
/bossa:bossa make compactCells in uber/h3 faster
```

To carry on in a new session, type `/bossa:bossa continue` in the same folder.

## Other skills

You can use these at any time. Type each as `/bossa:<name>`.

| Name | What it does |
| --- | --- |
| `sharpen` | Makes a task deeper, not bigger |
| `reframe` | Finds the expert words for what you're building |
| `architect` | Sketches the structure before the code |
| `interrogate` | Tries to break a change or a design |
| `show-me-your-work` | Keeps a log of every decision |
| `how`, `why`, `teach` | Explain the code, its history, or both |
| `technical-writing` | Writes clear docs and pull requests |

The other folders in `skills/` are helpers that these use.

## Change it

- **Another proof language:** write a file like [proof-languages/rattle.md](proof-languages/rattle.md), and name it in `skills/bossa/SKILL.md`.
- **The copied skills:** leave them as they are, so that a newer pstack can replace them.

## Credit

Bossa builds on [pstack](https://github.com/cursor/plugins/tree/main/pstack) 0.15.51 by Lauren Tan. The skills for the seven steps, and `bossa`, are new and modeled on it. All other skills are copied from it.

Bossa is under the [MIT license](LICENSE). The parts from pstack are under [its own MIT license](LICENSE-pstack).

The logo is based on photos by [Ben Tripp](https://unsplash.com/photos/copacabana-beach-ocean-waves-and-city-skyline-under-blue-sky-LphLcWRvXTU) and [Honorio](https://unsplash.com/photos/city-buildings-near-body-of-water-during-daytime-6AcC4emTBvw) on Unsplash, and [Rafael Arroyo](https://www.pexels.com/photo/scenic-aerial-view-of-rio-de-janeiro-coastline-36900642/) on Pexels.

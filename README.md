<img src=".claude-plugin/icon.png" alt="Bossa logo: a beach below a green mountain" width="160">

# Bossa

Skills for Claude Code that take an open source project from "this could be better" to a pull request, with a proof and a benchmark.

You approve a contract that says what the code must do. Claude then makes the code faster in any way it likes, and a proof checker refuses every version that breaks the contract. The result is ported to the project's own language and tested against the original.

**The proof covers the version in the proof language, not the port.** The port is tested, and the pull request has to say so.

**This is an early version.** The method comes from one real run, [a pull request to H3](https://github.com/uber/h3/pull/1379), which was done before the pack existed. No project has gone through the whole pack yet.

## Start

Install the pack:

```sh
claude plugin install bossa --marketplace M4rcus6/bossa
```

This needs Claude Code 2.1.275 or later. To try your own changes to the pack, load it from its folder instead, with `claude --plugin-dir /path/to/this/folder`.

Make an empty folder for the work, start Claude there, and type what you want:

```
/bossa:bossa make compactCells in uber/h3 faster
```

Claude works alone and stops for two things: your approval of the contract, and your yes before anything is public. To carry on in a new session, type `/bossa:bossa continue` in the same folder.

For a full example and one for every skill, read [the tutorial](docs/tutorial.md).

You need Linux on x86-64, git, `gh`, and a working [Rattle](https://github.com/anthropics/rattle) with its `rattle` and `antt` skills.

## Skills

Type each as `/bossa:<name>`.

| Path | What it does |
| --- | --- |
| `bossa` | Picks the right skill, and resumes |
| `search` | Finds functions worth proving and benchmarking |
| `setup` | Clones, builds and tests the project, and lists its rules |
| `contract` | Writes the contract from your words, and tries to cheat it |
| `benchmark` | Scores against the original, and tries to disprove the score |
| `solve` | Prototypes freely, proves the candidates, and improves the score |
| `port` | Turns the result into code and tests that the project would accept |
| `pr` | Writes the issue and the pull request |

| Any time | What it does |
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

All skills except the eight in the path, and the adapter in `docs/harness/`, are copied from [pstack](https://github.com/cursor/plugins/tree/main/pstack) 0.15.51 by Lauren Tan. The path skills are modeled on it. It is MIT licensed, and [LICENSE-pstack](LICENSE-pstack) has its license.

Bossa is MIT licensed too. See [LICENSE](LICENSE).

The logo is based on photos by [Ben Tripp](https://unsplash.com/photos/copacabana-beach-ocean-waves-and-city-skyline-under-blue-sky-LphLcWRvXTU) and [Honorio](https://unsplash.com/photos/city-buildings-near-body-of-water-during-daytime-6AcC4emTBvw) on Unsplash, and [Rafael Arroyo](https://www.pexels.com/photo/scenic-aerial-view-of-rio-de-janeiro-coastline-36900642/) on Pexels.

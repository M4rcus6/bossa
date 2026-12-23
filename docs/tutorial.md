# Tutorial: from a repo to a pull request

You will take one function, `compactCells` in Uber's H3, from "this could be faster" to a pull request. Then you will see an example of every skill.

The results shown here are real. They come from [the H3 work](https://github.com/uber/h3/pull/1379) that this pack was modeled on, which was done before the pack existed. Your own run will give other numbers.

## Before you start

You need Linux on x86-64, git, `gh`, and [Rattle](https://github.com/anthropics/rattle) with its `rattle` and `antt` skills. Start building Rattle first, because it takes hours. You can do everything up to the benchmark while it builds.

Make an empty folder, and start Claude in it with the pack:

```sh
mkdir compact-cells && cd compact-cells
claude --plugin-dir /path/to/this/pack
```

## The three commands to remember

```
/bossa:bossa make compactCells in uber/h3 faster     start
/bossa:bossa continue                                carry on, also in a new session
/bossa:bossa where are we? don't change anything     look
```

`/bossa:bossa` picks the step and follows it. You can also type any step yourself, as in the full example below.

Claude stops for two things only: your approval of the contract, and your yes before anything is public. Claude Code may still ask for permission to run commands, depending on your permission mode.

## The full example

### 1. Find something worth doing

```
/bossa:search uber/h3
```

You get `search.md`, with up to five functions and one recommendation. It also says whether the project merges pull requests from outside. If you already know the function, skip this step.

For `compactCells`, the reason was a slow case. H3 took 0.8 ms for 4,095 cells that are far apart, and 56.6 ms for 4,096.

### 2. Get the original working

```
/bossa:setup uber/h3 at v4.6.0
```

You get the project in `upstream/`, and `setup.md` with the build commands, the test results and a checklist of the project's rules. Read the rows marked "cannot". They are the rules that this computer can't check. In the H3 work, that was the MSVC compiler.

### 3. Say what must stay true

```
/bossa:contract compactCells replaces each full set of sibling cells by their parent. The result covers exactly the same area, with as few cells as possible. Any order is fine.
```

Claude writes rival contracts, tries to cheat each one, and shows you a table. In the H3 work there were four:

| Contract | What it promises |
| --- | --- |
| A | What a short reference algorithm returns |
| B | Exactly the largest cells that the input covers, once each |
| C | A list that expands back to the input, and no shorter one does |
| D | As B, but it accepts any input and returns errors |

**This is your most important decision.** The proof only shows that the code meets this contract. Ask before you agree:

```
What wrong program would still pass B?
Explain B with an example of 7 cells
```

Then choose:

```
B is approved. Archive the rest.
```

Claude tags that commit `contract-approved`. After that, nobody edits the contract without asking you again.

### 4. Decide what "better" means

```
/bossa:benchmark mostly used for filling areas on a map, but don't skew too much to one input
```

You get `bench/run.sh`, which prints one score. The original is 1.00, and lower is better. To change how much an input counts, edit the weights file before Claude tags the commit `benchmark-frozen`. To change it later, ask Claude to freeze it again, and don't compare old scores with new ones.

### 5. Let it work

```
/bossa:solve for 1 hour
```

You can leave now. Claude tries ideas without proofs, and proves only those that win. In the H3 work, this took 49 minutes:

| Proved version | Score |
| --- | --- |
| One table entry for each family of cells | 0.14 |
| Blocks of 64 bits | 0.06 to 0.08 |
| Final | 0.06 to 0.07 |

When you're back, look at what happened:

```sh
git log --oneline                     # each proved version
column -s$'\t' -t decisions.tsv       # each attempt, and why it was kept or dropped
git diff contract-approved --stat     # what changed since you approved
```

Not happy yet? Go on from the best version:

```
/bossa:solve for 2 more hours, and look at small inputs first
```

### 6. Doubt the result

```
/bossa:benchmark try to disprove the score
```

The H3 score meant "14 times faster". This question showed that 2 to 11 times was fairer for most large inputs, and that single-cell calls were 3 times slower. Do this before you tell anyone a number.

### 7. Turn it into code the project wants

```
/bossa:port
```

H3 is written in C, so the Rattle code can't go in. Claude writes the C version, tests it against the original, and fills in the checklist.

**The proof doesn't cover this version.** That is why it needs so many tests. The H3 port was compared with the original on 3.3 million random inputs.

Ask for less code if it looks like too much:

```
/bossa:port make it simpler, even if it's a bit slower
```

In the H3 work, that cut the code added to the library from 386 lines to 196. The port went from about 6.5 to 5 times faster than H3.

### 8. Submit it

```
/bossa:pr
```

Claude gives its opinion on whether the patch is ready, writes `issue.md` and `pull_request.md`, and lists everything that would become public. Nothing is sent yet. Read both texts, and question anything that sounds too general:

```
Are you sure that's true for every resolution?
```

That question found a wrong claim in the H3 issue. When you agree, say so:

```
Yes, post both
```

Sign the project's contributor agreement yourself if it has one. When reviewers answer, paste a link to the comment and ask:

```
/bossa:pr handle this review comment: LINK
```

## Every skill, with an example

### The path

| Type | To |
| --- | --- |
| `/bossa:bossa continue` | Find the first unfinished step and do it |
| `/bossa:search uber/h3, only src/h3lib/lib` | Look for good functions in one part of a repo |
| `/bossa:setup uber/h3 at v4.6.0` | Build and test a certain version |
| `/bossa:contract sort keeps every item and puts them in order` | Turn a sentence into a contract |
| `/bossa:benchmark memory counts as much as time` | Score something other than speed alone |
| `/bossa:solve for 3 hours` | Improve the score for a set time |
| `/bossa:port only the smallest useful change` | Get a patch that is quick to review |
| `/bossa:pr is it ready? don't write anything yet` | Get an honest opinion first |

### Think

**`sharpen`** makes a task deeper, not bigger, and gives you a better prompt. Use it when a request feels vague.

```
/bossa:sharpen make the JSON parser faster
```

**`reframe`** teaches you the expert words for what you're building, with links. Use it when you can describe a thing but don't know its name.

```
/bossa:reframe a table where a cell that finds its place taken waits for the next round
```

**`architect`** compares two structures before any code exists. Use it before a change that touches several files.

```
/bossa:architect split compact_cells into a fast part and a part that is easy to prove
```

### Check

**`interrogate`** sends several agents to break a change. It reports only what a run has proved. It costs more than the others, so use it on work that you're about to submit.

```
/bossa:interrogate the patches in port/
```

**`show-me-your-work`** logs each decision with its reason and evidence. `/bossa:solve` already uses it. Use it for other long tasks that you won't watch.

```
/bossa:show-me-your-work while you try to get the MSVC build working
```

### Understand

**`how`** explains what the code does.

```
/bossa:how does H3's compactCells find a cell's parent in its hash table?
```

**`why`** looks for the reason in commits and pull requests, and says what they don't answer.

```
/bossa:why does compactCells return an error for some duplicates but not all?
```

**`teach`** uses both to explain something until you get it. Use it before you submit, because you will have to answer the reviewers.

```
/bossa:teach me the sibling table in my pull request, so I can defend it
```

### Write

**`technical-writing`** makes docs, issues and pull requests clear.

```
/bossa:technical-writing rewrite submission/issue.md for someone who has never used compactCells
```

### Helpers

The other skills use these, and you rarely need to type them.

| Type | To |
| --- | --- |
| `/bossa:in-your-own-words` | Check that Claude understood your goal |
| `/bossa:unslop README.md` | Remove the signs of AI writing from a text |
| `/bossa:benchmark-checklist "the port is 5 times faster"` | Check one number before you repeat it |
| `/bossa:arena three designs for the table` | Get several attempts and combine the best parts |

The skills whose names start with `principle-` are short rules that the others read, such as `principle-attack-the-premise`.

## If something goes wrong

| Problem | What to do |
| --- | --- |
| The session ended or got too long | Start a new one in the same folder, and type `/bossa:bossa continue` |
| Claude started at the wrong step | Type the step you want, such as `/bossa:port` |
| The contract turns out to be wrong | `/bossa:contract B is wrong when the input is empty`. Later steps have to be done again. |
| The time ran out with no proof | `/bossa:solve for 1 more hour, prove the simplest version first` |
| Rattle isn't built yet | Do steps 1 to 4. They need only `antt`, the proof checker, which is built early on. |

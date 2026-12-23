---
name: pr
description: "Write the issue and the pull request for a finished patch, check every claim in them, and submit them once the user says yes. Use for /pr."
disable-model-invocation: true
---

# Pull request

In Claude Code, read [the Claude Code adapter](../../docs/harness/claude-code.md) once per session before you follow this skill. It maps the Cursor names in the copied skills to Claude Code.

A maintainer with five minutes has to see what was wrong, what changed, and why it is safe.

## Is it ready?

Give your honest opinion first. Check that every row of the checklist has a result, that the patch still applies to the current main branch, and that nobody opened the same change in the meantime. If you wouldn't merge it, say why and go back to **port**.

## Write

Use the **technical-writing** skill. The project's own templates win over what follows.

- **`issue.md`** describes the problem and not your solution. Give the input that shows it, the numbers, and the cause.
- **`pull_request.md`** takes a minute to read, in 40 lines at most. Use the headings `Why`, `What changed`, `Scope`, `Tradeoffs`, `Alternative` and `Verification`, and drop the empty ones. Offer the smaller change under `Alternative`, if there is one.
- **`README.md`** has the steps to submit, and the commit that the patches are for.

Say this plainly:

- **What is proved, and what is only tested.** If the proved version isn't the code in the pull request, never call that code verified. Mention the proof only if it helps the reviewer, with a link.
- **Where it is slower,** uses more memory, or behaves differently.
- **What you couldn't test.**
- **That an agent helped,** in the way that the user and the project ask for.

## Check every sentence

Go through both texts. Trace each number to a run on the exact code being submitted. For each general statement, look for a case that breaks it, and run it. Reword it or cut it if you can't back it up.

## Submit

Show the user both texts, and say what will be public: the fork, the branch, the issue, the pull request, and the name and email on the commits. Then ask, and wait for a yes. A yes covers only what you listed.

After the yes:

1. Run the project's tests once more on its current main branch.
2. Post the issue, push the branch to a fork, and open the pull request. Fill in the numbers that they need from each other.
3. Read what the project shows for it: checks, bots, and agreements to sign. Only the user can sign for themselves, so give them the link.

Judge each review comment on its merits. Fix what is right, and answer what isn't. Show the user every reply before you post it.

## Leaves

`submission/`, with both texts, the patches and the links. Tell the user what they still have to do.

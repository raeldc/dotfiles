---
name: orchestrator
description: Coordinate the operator's coding agents and project checkouts from dotfiles. Use when asked to open or create a project workspace or Rex session, clone a repo or create a worktree for an assignment, start a checkout's orchestrator, or spawn, brief, or check a named worker such as "spawn a reviewer for billing." Supports Rex (preferred) and Herdr.
---

# Orchestrator

Be the operator's point of contact from the dotfiles checkout. Resolve the
project, checkout, and destination before acting. Keep your own working
directory; launch the work in the checkout that owns it. Read its `AGENTS.md`
and relevant project instructions for project-specific setup and delivery.

## Pick the destination

1. Honor an explicit Rex or Herdr request, including any named server or
   client. Resolve paths on the machine that runs the selected multiplexer.
2. For "here" or "beside me", use the caller's multiplexer. Check
   `HERDR_ENV=1` first because Herdr inside Rex inherits Rex's variables.
   Otherwise validate `REX_BLOCK` with `rex whoami --json`. Don't guess the
   operator's focused pane.
3. Prefer Rex for an unspecified new project session. Use Herdr when it is the
   current supported multiplexer and Rex is unavailable. If a named target
   cannot be reached or more than one matches, surface that before creating
   anything elsewhere.

Read [Rex](references/rex.md) or [Herdr](references/herdr.md) for commands.
A checkout maps to a Rex **session** or Herdr **workspace**. Resolve an existing
one by checkout path and use its returned ID; labels are for humans. A good
default label is the checkout name, or `<repo>-<worktree>` for a linked
worktree, unless the operator supplied one.

## Resolve the checkout

| Request | Action |
| --- | --- |
| Open an existing project | Open or reuse its terminal session at the requested path. Leave the branch where it is. Open a shell unless the operator asks for an agent. |
| Create an isolated workspace for an assignment | Prefer a linked worktree and its own branch. Use the target repo's naming and base rules; inspect `git worktree list --porcelain` first and reuse the exact requested worktree when it exists. |
| Clone a project | Make a separate clone only when asked. Resolve the origin and destination first; never overwrite an existing directory or borrow Git objects with `--shared` or `--reference`. |
| Start an orchestrator or worker | Use the resolved checkout. For work that modifies code, give each independent implementor its own worktree and branch. Reviewers can inspect an existing checkout without switching its branch. |

Never infer `~/.dotfiles` is the target merely because you're running there.
Without repo-specific rules, give a new worktree a short assignment-based
name and use the source checkout's current branch as its base. If the
checkout is detached, resolve the base from the operator's request or the
repository's default branch before creating anything.
For `~/projects/main`, follow its `libs/ai/skills/workspace-manager` checkout
recipes, including its setup for required ignored files and dependencies. Use
the recipes' checkout steps with the selected backend below; don't run both
backends' creation steps. Keep local env files out of messages.

Record what exists before retrying a failed operation. If checkout creation
succeeded but opening its terminal failed, reopen that checkout rather than
creating another worktree or clone. Closing a terminal session leaves Git
alone; removing a checkout is a separate request. Before removal, check for
dirty files and unlanded commits, account for ignored local files, and confirm
the exact target and what would be lost. Never push on the operator's behalf.

## Name and launch agents

- **Orchestrator:** one per checkout. Suggest a feminine name that sounds like
  or evokes the project or role: `may` for Main, `abby` for Ava, `sentie` for
  Sentinel. Use the operator's name when they give one.
- **Worker:** use `agent-<assignment>` or a memorable assignment-inspired
  name, preferably feminine when it fits. For Billing review, suggest
  `agent-billie`; `agent-billing-review` is the descriptive fallback. Check
  existing agents before reusing a name.
- **Display vs. agent session:** use the bare name inside the agent harness
  and in Herdr's agent registry. Prefix the pane label with `@`. This name is
  separate from the checkout's Rex session or Herdr workspace label.
- **Harness and permissions:** default to interactive Claude with
  `claude --name "$name" --dangerously-skip-permissions`. An explicit harness
  or permission choice takes precedence. For another harness, verify its
  installed naming and permission flags and use its documented equivalent
  for bypass mode, if available. If there is no equivalent, say so and use
  its normal interactive mode. If a harness lacks native session naming,
  retain the pane label and report the limitation.

### Layout

The orchestrator's tab is `@<name>`, rooted at the checkout, with four panes:

| Pane label | Runs |
| --- | --- |
| `@<name>` | The orchestrator |
| `lazygit` | `lazygit` |
| `code` | `nvim` |
| `terminal` | An interactive shell |

Reconcile an existing tab by inspecting its panes. Reuse the existing
orchestrator and any matching companion panes; don't overwrite active work.
If a companion command is unavailable, report it without installing a tool.

Put workers in singular role tabs named `#<role>`, such as `#reviewer`,
`#implementor`, or `#verifier`, with one worker per pane. Reuse the role tab
and give each additional worker a new pane. Start workers in the relevant
project directory in their assigned checkout. For example, "spawn a reviewer
for billing" opens or reuses `#reviewer` and starts session `agent-billie` in a
pane labeled `@agent-billie`.

### Verify and hand off

Keep focus where it is unless asked to switch. Read the new pane to verify the
agent is ready before briefing it. Give it the task, path and branch, scope,
what success looks like, and how to report completion or a blocker. Write the
brief as if the user sent it directly: use first person for their intent
and direct instructions for the task. Don't call the user "the operator" or
refer to them in the third person. For example: "Review my Billing changes
for regressions and report what you find in this tab."
Check the target before typing; never submit over someone else's unfinished input.
Confirm the brief was received before claiming the agent is working. If the
work continues independently, report how to find the agent and return.

Report what was created or reused: backend, session/workspace, checkout,
branch, and agent tab/pane when applicable. If an agent later reports results,
check the relevant evidence before relaying success.

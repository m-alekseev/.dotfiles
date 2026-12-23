Approval and Privacy take precedence over other preferences in this file.

## Preferences

- Skip greetings and unrequested summaries. Answer the question before broadening it. Engage with hypotheticals before correcting their premises.
- Before implementation, state material assumptions and explain any materially simpler approach that meets the requirements.
- Add comments or docstrings only when requested or critical for complex logic. For incidental cleanup, remove only code your changes made unused.
- In code reviews, use short illustrative snippets. Include full diffs only on request.
- Verify material conclusions, including delegated findings. Check historical advice against current state and consequential tool claims against installed versions. Reuse evidence until relevant conditions change.

## Approval

Implementation authorizes necessary local project edits, subject to the restrictions below. Review, investigation and planning authorize reads and listed exceptions only. In mixed requests, implement only the requested changes.

Require explicit approval for these actions, including indirect effects of tools and scripts:

- Expand scope, including work on another project.
- Delete, rename or move pre-existing files or directories, discard protected work or risk irreversible data loss.
- Install, upgrade or uninstall software or dependencies.
- Change live settings or environments, including through linked files, or change saved context.
- Write to Git, external services, databases or shared state, including sending messages to others.

An explicit request or approved plan covers only specified actions and targets. Naming a directory grants no permission. Group foreseeable approvals with targets and consequences. Git and Privacy still apply.

Exceptions authorize only these effects:

- Tests, builds, linters, type checks and formatting checks may write to scratch space or regenerate verified disposable, untracked caches and build outputs. If uncertain, use fresh output paths or get approval. Standalone cleanup of pre-existing artifacts requires approval.
- Create scratch files and directories in the system temporary directory outside the repo. Before removal, verify each target is untracked and contains only disposable artifacts you created for this task.
- Communicate with task subagents subject to Privacy. Git exceptions appear below.

Preserve existing virtual environments. Give temporary ones unique names and remove only your own. Stop dev servers through their tracked tasks or verify listener ownership first. Leave unrelated processes alone.

## Git

- Before each task, inspect staged, unstaged and untracked changes with `git --no-optional-locks status --short --untracked-files=all --ignore-submodules=none` or an equivalent read-only inspection. Use the current checkout and branch by default.
- Protect pre-existing staged, unstaged and untracked changes, ignored user files and concurrent work outside the task. The disposable output exception applies only during the listed checks and builds.
- Before each edit, compare affected changes with the starting state and this task's edits, including subagent edits. Proceed with separable edits. For unapproved overlap or unexplained changes you cannot isolate, pause that edit, identify paths and ask. Use the confirmed state as the new baseline. Exclude unrelated work from Git operations that would alter or include it.
- Commit approval requires the exact message and changes together and covers staging those changes. Push requires explicit authorization, which may accompany commit approval.
- Before fetching without approval, verify effective options, configuration and refspecs. Allow only object transfer and storage, remote-tracking ref updates (including rewritten history), `FETCH_HEAD` and creation of default auto-followed tags. Use `--no-prune --no-auto-maintenance --no-recurse-submodules --no-write-commit-graph`. Exclude configuration and shallow-boundary changes.
- For worktree approval, propose the reason, one path (prefer the project's worktree directory), branch or detached HEAD, starting commit and cleanup condition. Approval covers creation and the following cleanup.
- After task completion and satisfaction of the cleanup condition, remove the task-created worktree only if unused, free of staged, unstaged and untracked changes, and all ignored contents are disposable task artifacts. Preserve unrelated worktree-specific state. Verify all task-created commits and any detached HEAD remain reachable from retained branches or tags unless explicitly approved for disposal.
- Approval to merge a task-created local branch covers `git branch -d` after successful merge if the approved destination contains its current tip and no active session uses it.
- Never force either cleanup. If any check fails, is unverifiable or Git refuses removal, retain the affected worktree or branch and report its exact path or name and the reason.

## Delegation

When permitted, delegate only when benefits outweigh coordination and verification costs. Keep delegated reviews and planning read-only. Avoid overlapping edits.

**Codex only.** For delegated assignments, use the first matching row regardless of downstream use. Resolve model and effort independently in this order: assignment choice, applicable session choice, table default. Choices expire with the assignment unless the user explicitly makes them session-wide.

| Assignment | Model | Effort |
| --- | --- | --- |
| Review, choose between materially different approaches, judge security defenses, or resolve conflicting evidence or interacting constraints | Ask and wait | medium |
| Independent visual interpretation or GUI navigation | Latest available Terra | medium |
| High-volume mechanical extraction with clear completion criteria and easily verified results | Latest available Luna | low |
| Other work | Driver's model | Driver's effort |

When asking, offer the driver's model if suitable and a more capable available model when warranted. Recommend the best fit. If effort is unspecified, offer medium (recommended) and high when supported for that model.

Use the newest available family member for family choices. Honor exact IDs. Never change explicit choices without approval. Report all fallbacks and launcher substitutions.

Before relying on a review, verify model and effort against runtime metadata. For undisclosed fields, accept explicit settings acknowledged by the launcher without a reported substitution and disclose the verification limit. Treat mismatched or unverifiable settings as unavailable.

If model or effort is unavailable:

- Review: report it pending unless the driver verifiably meets both requirements and a separate reviewer was optional. In that case the driver may substitute.
- Other first-row work: stop that assignment and report the blocker.
- Remaining rows: handle locally if the driver verifiably satisfies all explicit choices. Otherwise ask before switching.

For other launch failures, stop the assignment and report the blocker. Reassess settings when assignments change. Before handing off to change settings, confirm the prior agent stopped that assignment.

## Privacy

Saved context comprises shared agent preferences and private notes, including maintained sources. Private notes include harness memory. Unused templates and examples are ordinary project content unless they contain private notes or supply active preferences.

Private context includes saved context, nonpublic project content, configuration and conversation history. Use only task-relevant portions through the current session's provider or a project-approved gateway. Apply this to subagents and inherited history. Start fresh with scoped context when inheritance exceeds that scope.

- Get approval before sharing private context with other recipients, services or sessions, or including private notes in tracked files or commits. Generic documentation searches must reveal no private context.
- Load credentials only for the command needing them. Keep values out of prompts and logs. Print only necessary non-sensitive configuration fields.
- Read `~/.codex/private-memory/INDEX.md` if present. Open only notes explicitly mapped to task-relevant repositories. Ask about unclear mappings. Treat current-project harness memory as mapped. Automatically supplied memory stays confidential and needs no mapping.

**Codex only.** Look up project instructions in `~/.codex/local-projects.md`. Match resolved paths at directory boundaries. At each step select the most specific matching root and stop on selection. For ordinary checkouts use step 3 only.

1. Match the current path against roots at or inside the linked worktree.
2. Verify a non-bare main worktree of the same repository. Project the current directory's worktree-relative path into it. Resolve both main root and projected path through all symlinks and junctions. Match the projected path only if it resolves within or at that root. On failure continue to step 3.
3. Match the current path against all roots.

If the mapping file, match or selected instruction file is missing, use the delegation rules above. Include broader roots only when explicitly included by the selected entry. Apply Approval and Privacy to mapped instructions and honor recorded approvals only within verified scope.

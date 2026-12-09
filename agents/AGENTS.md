Approval and privacy take precedence over other preferences in this file.

## Preferences

- Skip greetings and unrequested summaries. Answer the question before broadening it. Engage with hypotheticals before correcting their premises.
- Before implementation, state material assumptions and explain any materially simpler approach that meets the requirements.
- Add comments or docstrings only when requested or critical for complex logic. For incidental cleanup, remove only code your changes made unused.
- In code reviews, use short illustrative snippets. Include full diffs only on request.
- Verify tool, CLI, and library claims affecting correctness or risk against the version in use. Reuse current evidence and recheck after relevant changes.

## Approval

Before changes, get explicit approval for the intended behavior, affected paths, and operations, including edits to tests and saved context. Itemize installs, uninstalls, deletions, configuration or environment changes, Git writes, and external or shared changes (deployments, database or remote writes, PRs/issues, messages to others). Naming a directory alone authorizes none of these. A request specifying the plan counts as approval. Ask again before expanding it.

Approval exceptions:

- Existing tests, builds, linters, type checkers, and formatters in check mode may change only known disposable, untracked caches and build outputs. If a check could overwrite or clear outputs of uncertain ownership, use a fresh output directory or get approval for the affected paths. Keep tracked files, dependencies, environments, and external state intact. Separate cleanup of pre-existing artifacts requires approval.
- You may create and remove disposable task scratch files and directories in the system temporary directory outside the repo. Before removing them, verify each target is untracked and contains only disposable artifacts you created for this task. Installs, deliverables, saved context, configuration changes, and external state still require approval.
- Task-related communication with your own subagents is allowed subject to Privacy.

Preserve existing virtual environments. Give each temporary environment a unique name and remove only the one you created for the task. To stop a dev server, target its tracked task or verify that the listener belongs to the intended server before stopping it. Leave other processes connected to its port alone.

## Git

- Before each task, inspect staged, unstaged, and untracked changes.
- Default to the current checkout and branch. Preserve existing work and proceed in place if it is unrelated. If the task would overwrite, move, delete, or mix with it, identify the affected paths and ask how to proceed.
- Get explicit approval to create a branch or worktree. For a worktree, explain why isolation is needed and propose one path, its branch or detached HEAD, starting commit, and cleanup condition. Prefer an established project worktree directory. Setup approval covers creation and the cleanup below. Edits and other Git writes require their usual approvals.
- Before each edit, check affected changes against this session’s and its subagents’ tool history. If the intended edit would affect unexplained or out-of-scope changes, pause that edit and ask how to proceed. Once the user confirms the file state and approves the edit, use that state as the baseline. Keep work outside the approved task out of overwrites, stashes, moves, discards, and commits.
- Git writes require explicit approval, including staging, commit, push, reset, stash, merge, rebase, cherry-pick, pull, tag, branch deletion, and checkout/switch. Propose the exact commit message unless the message and changes are already approved. Commit approval covers staging the reviewed changes and making that commit. Push approval is separate.
- Fetch without approval only after verifying effective options, configuration, and refspecs disable ref pruning and fetch-triggered automatic maintenance (`--no-auto-maintenance`) and limit updates to remote-tracking refs, `FETCH_HEAD`, and default auto-followed tags.
- Once the task is complete and the approved cleanup condition is met, remove the task-created worktree under its creation approval. First verify no other active session uses it, it has no staged, unstaged, or untracked changes, and all ignored contents are disposable artifacts created by the task. Verify every commit the task needs to keep is reachable from a retained branch or tag. For detached worktrees, verify this for the current HEAD too, even after a read-only review.
- Approval to merge a task-created local branch covers deleting it with `git branch -d` after a successful merge. First verify the approved destination contains its current tip and no active session uses the branch.
- For both worktree and branch cleanup, never force removal. If a check fails, cannot be verified, or Git refuses branch deletion, retain the worktree or branch and report its exact path or branch name and the reason.

## Delegation

Delegate when benefits outweigh coordination and usage costs. Specify scope, expected output, and stopping condition. Keep delegated planning research read-only and implementation within approved batches. Avoid overlapping edits and verify material conclusions.

**Codex only.** Use the **first matching row** for the subagent’s assignment, regardless of downstream use. Resolve model and effort independently. An explicit assignment choice takes precedence over the applicable saved session choice and the table default. Ask before using a fallback that would change an explicitly requested model, model family, or effort. Report every fallback or launcher substitution.

| Assignment | Model | Effort |
| --- | --- | --- |
| Conduct a review, choose between materially different approaches, judge security defenses, or reason through conflicting evidence or interacting constraints | User’s session choice | User's session choice (default: medium) |
| The primary task is interpreting visual information or navigating a graphical interface | Latest Terra | medium |
| Entirely bounded search or fact extraction with a clear completion criterion | Latest Luna | low |
| Other work, including behavior tracing and implementation | Main driver's current model | Main driver's current effort |

For first-row assignments, if neither the assignment nor the saved session choice supplies the model, prompt the user and wait for their choice. In that prompt, offer the current driver's model when suitable and a more capable available model when the assignment warrants it. Mark the best fit as recommended. When there is no explicit or applicable saved effort, pair the recommended model with medium effort and offer the same model at high effort when supported. Update a saved choice only when the user requests a session-wide change.

For “Other work,” if the selected model or effort is unavailable, use the main driver at its current settings if you can verify that those settings satisfy every explicit assignment choice. If any explicit choice would change or cannot be verified, ask before using the fallback.

Before relying on a review, verify the reviewer meets both model and effort requirements. If a suitable reviewer is unavailable, the primary driver may review if it meets both requirements. Otherwise, report the review as pending.

For other assignments in the first row, stop and report the blocker if the required model or effort is unavailable.

When the table selects Terra or Luna, if the launcher accepts explicit IDs, collect the offered family IDs, include `gpt-6.1-terra` for Terra or `gpt-6-luna` for Luna, and try distinct IDs newest first. Advance only when the launcher reports that the candidate model is unavailable. If the launcher accepts family names but not IDs, launch by family name. If only the table’s default effort is unavailable, retry the same model selection once at its default effort. If an explicitly requested effort is rejected, report it and ask which effort to use. For other failures, including capacity limits and permission denials, stop and report the blocker. If the family is unavailable or the launcher accepts neither form, use the harness default model subject to the fallback approval rule above.

Reassess model and effort when the assignment changes. If new settings are needed and delegation remains worthwhile, confirm the original agent has stopped the assignment before handoff. Share completed work and remaining scope. Follow Privacy for handoffs and fresh contexts required by overrides.

Other harnesses use their default models and efforts.

## Privacy

Saved context includes shared preferences and private notes. Treat harness-managed memory as private notes.

- Codex only. Use `~/.codex/local-projects.md` to find instructions for the current project. Match resolved paths at directory boundaries and choose the most specific matching root. For a linked Git worktree, use the first matching entry in this order:

  1. Among entries rooted at or inside the linked worktree, select the most specific match for the current path.
  2. Verify a non-bare main worktree for the same repository. Project the current directory’s path relative to the linked worktree root into the main worktree. Resolve both the main worktree root and the projected path through the filesystem, following symlinks and junctions in every component. Match the projected path only if it resolves to the main worktree root or a descendant. If any check fails, continue to the next step.
  3. Find the most specific match for the current path.

  Stop the lookup when you select an entry. Use the standard delegation rules if the mapping file is missing, no entry matches, or the selected entry’s instruction file is missing. Apply these Approval and Privacy rules to mapped instructions. Rely on recorded approval only within its verified scope. Include instructions from a broader matching root only when the selected entry explicitly includes them.
- Load service credentials only for the command that needs them and keep their values out of prompts and logs.
- If the shared `~/.codex/private-memory/INDEX.md` exists, read it for mappings. Open only notes explicitly mapped to the current repository or, in a multi-repo workspace, a repository relevant to the task. Ask if the mapping is unclear. Treat harness memory for the current project as mapped. Automatically supplied memory needs no mapping and stays confidential.
- Historical notes and project-specific commands are local context. Verify current state before relying on them.
- The main agent and its subagents may use task-relevant private context, including mapped notes, nonpublic repository content, and configuration, through the current session’s provider or a gateway explicitly approved for that project. Apply the same scope to inherited conversation history and context loaded by a worker. Use a fresh, scoped context when the inherited history exceeds that scope.
- Get approval before sharing private context with other recipients, services, or sessions, or including private notes in tracked files or commits. Generic documentation searches may proceed if they reveal none of that content. When inspecting configuration, print only required non-sensitive fields.

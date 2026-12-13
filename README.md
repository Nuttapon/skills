# Agent skills

I use [checkpoint](skills/checkpoint/SKILL.md) to record why I made a change.
In a new session, [recall](skills/recall/SKILL.md) compares that note with the current files.

## Install

Use Node.js 22.20 or later for the installer. Choose your agent and project scope.
Check for existing skills with the same names before you install.

```sh
npx skills add Nuttapon/skills --skill checkpoint
npx skills add Nuttapon/skills --skill recall
```

For a manual install, copy each folder from [skills](skills) into your agent's skills directory.
Keep the scripts beside their SKILL.md file in the original folder structure.

## Try it

1. Ask your agent to fix a small issue.
2. Enter `/checkpoint csv-export` before you close the session.
3. Open a new session in the same project.
4. Enter `/recall csv-export` to review the work.

Some agents use `$checkpoint` and `$recall`. You can also ask by name.

The scripts use a POSIX shell and standard macOS or Linux tools. Git is optional.
Each save creates a plain text file under `~/.checkpoints/<project>/<topic>/`.
The project key comes from the absolute Git root or the current directory outside Git.
If you move the project, the key changes.

The files stay on your machine. Your agent reads their contents when you recall a topic.
Remove secrets before you save. The filter can miss sensitive text.

[Examples and guides](https://me.archvibe.dev/skills) · [MIT license](LICENSE)

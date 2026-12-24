# Personal defaults

Linked to `~/.claude/CLAUDE.md` from the dotfiles repo (`claude/CLAUDE.md`), so
it applies to every project. Repo-specific rules go in that repo's `CLAUDE.md`.

## Linear

Work on personal repos (`github.com/bradenaa/*`, or a repo in the table below)
is tracked in Linear: workspace `sneeze`, team **Personal** (key `SNE`). Repos
that aren't personal, such as work repos, don't use this.

Each repo belongs to one product. The product is a label in the `product` group,
which exists for both issues and projects:

| Repo                | Product             |
| ------------------- | ------------------- |
| `apartment-scraper` | `apartment-scraper` |
| `beehive`           | `homelab`           |
| `buflodge`          | `personal-finance`  |
| `dotfiles`          | `dotfiles`          |
| `gesundheit`        | `gesundheit`        |
| `idea-bot`          | `idea-bot`          |

Identify the repo by its GitHub name (`git remote get-url origin`), or by its
folder name if it has no remote.

- **Stay in your product.** Filter issue and project lists by the product label.
  Don't read, change or comment on other products' issues unless asked.
- **Before creating an issue,** search the product for an existing one.
- **Every new issue** gets team Personal, the product label, and a project if
  one fits. Add `Bug`, `Feature` or `Improvement` when the kind is clear.
- **Every new project** gets the matching `product` project label.
- **When you start an issue,** move it to In Progress and put its ID in the
  branch name and PR title (`sne-42-short-title`, `SNE-42: Short title`).
- **When its PR merges,** move it to Done, unless Linear already has.
- **Repo not in the table:** ask which product it belongs to, or whether to make
  a new one. For a new one, create the label in both `product` groups. Then add
  the row here, as a change to the dotfiles repo.

# Higgsfield Video AI + Claude Code Setup

This repo sets up the official [Higgsfield CLI](https://github.com/higgsfield-ai/cli)
(`@higgsfield/cli`) so it can be used from Claude Code to generate and edit AI video,
image, audio, and 3D content directly from chat.

## 1. Install the CLI

```bash
./setup-higgsfield.sh
```

This installs `@higgsfield/cli` globally via npm. You can also install it manually:

```bash
# npm (cross-platform)
npm install -g @higgsfield/cli

# curl (macOS/Linux)
curl -fsSL https://raw.githubusercontent.com/higgsfield-ai/cli/main/install.sh | sh

# Homebrew (macOS/Linux)
brew install higgsfield-ai/tap/higgsfield
```

## 2. Authenticate

Login is an interactive browser flow tied to your own Higgsfield account, so run it yourself
(this cannot be done on your behalf):

```bash
higgsfield auth login
```

Verify it worked:

```bash
higgsfield account
```

## 3. Use it with Claude Code

Once installed and authenticated, just ask Claude Code to generate something
("bir orman sabahı videosu oluştur", "generate a 5s drone shot over mountains") in a
session that has this repo checked out. The `.claude/skills/higgsfield-video/SKILL.md`
skill teaches Claude the CLI's commands/flags so it can run generation jobs directly as
shell commands, check job status, and manage credits/cost.

You can also run commands yourself:

```bash
higgsfield generate create nano_banana_2 --prompt "a quiet beach at sunrise" --wait
higgsfield model list --json
higgsfield generate list --json
```

See the [CLI repo](https://github.com/higgsfield-ai/cli) for the full model catalog
(`MODELS.md`) and command reference.

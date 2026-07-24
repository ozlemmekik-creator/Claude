---
name: higgsfield-video
description: Generate or edit AI video/image/audio content using the Higgsfield CLI (@higgsfield/cli). Use when the user asks to create, generate, animate, or edit a video/image with Higgsfield, or asks for AI video generation in general and the Higgsfield CLI is installed.
---

# Higgsfield Video AI

Wraps the official Higgsfield CLI (`higgsfield`, https://github.com/higgsfield-ai/cli) so
generation requests can be run directly as shell commands.

## Prerequisites

Check the CLI is installed and authenticated before generating anything:

```bash
higgsfield version
higgsfield account
```

If either fails, tell the user to run `./setup-higgsfield.sh` (installs the CLI) and then
`higgsfield auth login` themselves — login is an interactive browser flow tied to their own
account and cannot be completed on their behalf.

## Picking a model

List available models before generating if unsure which one fits:

```bash
higgsfield model list --json
higgsfield preset list video-explainer --json   # curated presets, if relevant
```

## Generating

Always pass `--wait` for a single request so the command blocks and prints the result URL
(use `--json` too if you need to parse the output).

Text/image-to-video example:

```bash
higgsfield generate create kling3_0 \
  --prompt "slow camera push through a forest clearing at dawn" \
  --start-image ./first.png \
  --duration 5 --mode pro --sound off --wait
```

Another video model:

```bash
higgsfield generate create seedance_2_0 \
  --prompt "drone shot over a mountain valley at sunrise" \
  --aspect_ratio 16:9 --duration 5 \
  --resolution 4k --mode std --bitrate_mode high --genre noir --wait
```

Quick image example:

```bash
higgsfield generate create nano_banana_2 --prompt "a quiet beach at sunrise" --wait
```

Check exact parameters per model (they differ) with:

```bash
higgsfield model show <model_name> --json
```

## Job management

```bash
higgsfield generate list --json     # recent jobs
higgsfield generate get <job_id>    # status/result of a specific job
higgsfield generate cost <model>    # estimate credit cost before running
```

## Notes

- Credits are consumed per generation; use `higgsfield generate cost` first if the user cares
  about spend, and check `higgsfield account` for remaining balance.
- Full model catalog and parameter schemas live in the CLI repo's `MODELS.md`.
- Never fabricate flags or model names — run `higgsfield model list`/`show` to confirm before
  using a model you're not sure about.

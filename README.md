# shortdrama-lite-pipeline

Single-skill lightweight Chinese short-drama pipeline for Codex.

It merges the previous two-skill split:

- `novel-to-shortdrama-script`
- `shortdrama-prompt-groups`

into one explicit skill:

- `shortdrama-lite-pipeline`

## What It Does

Use `$shortdrama-lite-pipeline` when you want a compact path from:

- Chinese novel/prose/story source to a short-drama script; or
- an existing short-drama script to an asset list, storyboard table, and 4-15 second AI video prompt groups; or
- the full lightweight chain from source story to copy-ready prompt groups.

It is intentionally not a replacement for the fuller local production skills:

- Use `ai-short-drama` for full production packages with character bios, asset locking, CSVs, platform files, and validation.
- Use `ai-video-storyboard` for storyboard-image contact sheets and visual reference prompt packs.
- Use `ai-comic-drama-audio-first` or `dreamina-cli` for audio-first Dreamina/即梦 execution.
- Use `make-video` for HyperFrames/OpenVideo rendered video work.

## Install

```bash
./install.sh
```

The installer links the single skill into:

- `~/.codex/skills/shortdrama-lite-pipeline`
- `~/.claude/skills/shortdrama-lite-pipeline`
- `~/.openclaw/skills/shortdrama-lite-pipeline`
- `~/.agents/skills/shortdrama-lite-pipeline`

It also removes old symlinks created by this workflow for:

- `novel-to-shortdrama-script`
- `shortdrama-prompt-groups`
- `storyboard-lite`

Non-symlink directories are left untouched.

## Example

```text
使用 $shortdrama-lite-pipeline，把下面这段小说改成 3 集短剧，每集 1 分钟，并继续生成轻量分镜和 4-15 秒视频组提示词：
女主被继母逼着替妹妹嫁给传闻中毁容的总裁。婚礼当天，她发现总裁竟是三年前救过她的人。
```

```text
使用 $shortdrama-lite-pipeline，根据下面这段已有剧本生成自动资产清单、分镜表和可直接粘贴到即梦的视频组提示词：
女主推开办公室门，看见桌上的合同。老板说：“你终于来了。”
```

## Validate

```bash
./scripts/validate_repo.sh
```

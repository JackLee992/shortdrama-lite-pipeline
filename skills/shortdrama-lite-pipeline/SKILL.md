---
name: shortdrama-lite-pipeline
description: Lightweight Chinese short-drama preparation pipeline. Use when explicitly invoked or when the user specifically wants a simple one-skill path from Chinese novel/prose/story text or an existing short-drama script to a short-drama script, compact asset list, storyboard table, and 4-15 second paste-ready AI video prompt groups for platforms such as Dreamina/即梦 or 小云雀. Do not use for full AI short-drama production packages, asset locking with IDs and reference images, storyboard-image prompt packs, audio-first drive.wav workflows, Dreamina CLI submission, lip sync, or HyperFrames/OpenVideo rendering.
---

# Short-Drama Lite Pipeline

Use this skill as a compact bridge from source story or existing script to copy-ready short-drama video generation inputs.

## Route

First classify the input:

- `Novel/prose/story source`: adapt it into a lightweight short-drama script, then optionally continue to storyboard and video prompt groups.
- `Existing script/episode/scene`: skip adaptation and go directly to asset extraction, storyboard, and video prompt groups.
- `Confirmed shot list`: preserve the shot order and convert it into prompt groups without inventing new plot events.

Ask only for missing hard parameters:

- For novel/prose adaptation, require target episode count and minutes per episode.
- For script-to-prompt work, proceed with defaults if story type or art style is missing.

## Boundaries

Keep this skill lightweight. If the user wants a complete production package with character bios, asset IDs, reference-image requirements, CSV validation, or platform handoff files, use the broader AI short-drama skill instead. If the user wants audio-first generation, `drive.wav`, beat maps, lip sync, or Dreamina CLI submission, use the audio-first or Dreamina CLI skills. If the user wants storyboard-image contact sheets or character/product/environment reference prompts, use the AI video storyboard skill.

## Workflow

1. Normalize the request.
   - Identify whether the user supplied novel/prose, script, or shot list.
   - Capture story type, art style, target episode count, minutes per episode, and requested output scope.
   - Use defaults only for prompt-group work: story type `都市职场`, art style `真人现代都市`, Markdown output.

2. If the input is novel/prose, read `references/script-adaptation.md`.
   - Produce `## 改编总纲`, `## 分集大纲`, and `## 正式剧本`.
   - Keep the script shootable: short lines, visible action, clear scene headers, and a hook per episode.
   - If the user only asked for a script, stop after the script.

3. If the output includes storyboard or platform prompts, read `references/prompt-groups.md`.
   - Extract lightweight asset names without asset IDs.
   - Build a compact storyboard table.
   - Build `## 视频组列表` using 4-15 second groups.

4. Preserve user text faithfully.
   - Do not add plot events beyond the source/script unless explicitly asked to adapt prose into short drama.
   - Copy existing dialogue verbatim when turning a script into storyboard or video groups.
   - Keep sound diegetic: dialogue, environmental sound, action sound, and foley. Do not add background music unless the user explicitly asks.

## Output Modes

Use the smallest complete output matching the request:

- `Script only`: 总纲 + 分集大纲 + 正式剧本.
- `Prompt groups only`: 自动提取资产清单 + 分镜表 + 视频组列表.
- `Full lite pipeline`: 总纲 + 分集大纲 + 正式剧本 + 自动提取资产清单 + 分镜表 + 视频组列表.

## Quality Gate

Before final output, internally verify:

- The chosen route matches the input type.
- Required episode count and minutes are present for novel/prose adaptation.
- Every episode has a clear conflict and ending hook when a script is generated.
- Every original script dialogue line appears in the relevant storyboard and video group.
- Every video group is 4-15 seconds and has scene, visible characters, props, timed beats, visuals, camera movement, sound, and technical constraints.

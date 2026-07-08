# Script Adaptation Reference

Use this reference when the input is Chinese novel, prose, or story source and the user wants a lightweight short-drama script.

## Required Inputs

- Source text: full story, chapter excerpt, or pasted prose.
- Episode count `N`.
- Minutes per episode `M`.

If `N` or `M` is missing, ask for the missing value before writing the formal script. If the source is too long for the current context, ask for batches and maintain the confirmed main plot, characters, foreshadowing, and episode plan across batches.

## Default Structure

```markdown
# 《{作品名}》短剧剧本
# 集数：{N}集 | 单集：{M}分钟 | 目标台词量：约{M*150}字/集

## 改编总纲
## 分集大纲
## 正式剧本
```

For large `N`, produce 总纲 + 分集大纲 first, then write requested episode ranges. Do not output XML, platform IDs, internal checklist text, or tool-call narration.

## Adaptation Workflow

1. Extract the story core.
   - Title, genre, era, protagonist, supporting roles, antagonist, key relationships.
   - Main conflict, reversal points, identity gap, information gap, emotional pull, and character arc.
   - Weak subplots that should be removed or compressed.

2. Choose the adaptation strategy.
   - State 3-5 principles: narrative core, rhythm, emotional tone, and constraints.
   - Decide what to keep, compress, delete, or externalize.
   - Choose the audience information pattern: protagonist-known, audience-anxious, audience-omniscient, or synchronous discovery.

3. Build the episode skeleton.
   - Total duration = `N * M` minutes.
   - Use a simple three-act shape: setup, escalation, payoff.
   - Give each episode one core emotion, one supporting emotion, and one ending hook.
   - Place strong retention beats around 10%, 30%, 50%, 70%, and 90% of the story when useful.

4. Write shootable scenes.
   - Each episode should usually have 2-5 scenes.
   - Each scene should run roughly 20-60 seconds.
   - Pure visual moments without dialogue should normally be under 15 seconds.
   - Keep dialogue short, direct, and high-information; most lines should be under 20 Chinese characters.

## Short-Drama Priorities

- Open with pressure: crisis, humiliation, escape, forced marriage, betrayal, rebirth, accident, identity gap, or immediate threat.
- Convert inner monologue into action, dialogue, props, environment, OS, or visible reaction.
- Preserve emotional value over literal prose order.
- Keep the main line simple. Retain side characters only when they strengthen the central conflict.
- Use action and conflict to explain setting; avoid long exposition.
- Each episode should contain at least one of: shock, hurt, payoff, reversal, reveal, or decision.

## Common Tone Patterns

| Type | Emotional Direction |
| --- | --- |
| 甜宠 | sweetness with light hurt and surprise |
| 复仇 | compression, counterattack, release |
| 重生逆袭 | expectation, payoff, warmer close |
| 家庭伦理 | grievance, pressure, confrontation, repair |
| 战神/赘婿 | hidden identity, humiliation, reveal, dominance |
| 虐恋/追妻 | misunderstanding, regret, pursuit, truth |
| 萌宝/寻亲 | misrecognition, discovery, reunion |

## Episode Outline Format

For `N <= 20`, expand each episode:

```markdown
### 第{N}集：{集标题}
**戏剧功能：** {建立/发展/高潮前积累/高潮+余波/收束}
**场景核心：** {this episode's main viewer experience}
**原文来源：** {chapter/section/source cue}
**核心情绪：** {shock/hurt/payoff + details}
**信息差：** {pattern + use}
**删减决策：** {what is removed/compressed and why}
**集末钩子：** {last 5-10 seconds}
**卡点：** {none or type}
```

For `N > 20`, use one row per episode. The table must have exactly `N` episode rows; do not use range rows such as `第3-5集`.

## Script Format

Use this format for each episode:

```markdown
## 第{NN}集：{集标题}

**目标时长：** {M}分钟
**剧情梗概：** {200-300字}

---

### {场号} {场景名} {时间}/{内外}
人物：{人物1} {人物2}

△{environment, light, important props}
△{specific action, expression, position, and reaction}
{人物名}：{short spoken line}
{人物名}：{short spoken line}
△{action or visible turn}
[硬切]
```

Use `OS（人物名，情绪）：` only when action and dialogue cannot reveal a secret, misunderstanding, or unsaid thought. Use transitions sparingly: `[硬切]`, `[淡入]`, `[闪白]`, `[闪黑]`, `[叠化]`.

# Prompt Groups Reference

Use this reference when the output includes asset extraction, storyboard rows, or 4-15 second AI video prompt groups.

## Options

Story type suggestions:

- 都市职场
- 甜宠恋爱
- 悬疑惊悚
- 热血动作
- 仙侠玄幻
- 家庭温情
- 喜剧幽默
- 科幻末世
- 历史史诗
- 心理剧情
- 恐怖超自然
- 成长剧情

Art style suggestions:

- 真人现代都市
- 真人古装中国
- 真人武侠
- 2D 国风
- 2D 日漫
- 2D 扁平设计
- 2D 成熟都市恋爱
- 3D 动画
- 3D 国风
- 3D 国风赛博
- 3D 黏土定格

Accept custom user-provided values.

## Asset Extraction

Output `## 自动提取资产清单` before the storyboard unless the user asks to omit it.

Use exactly these columns:

```markdown
| 名称 | 类型 | 描述词 | 出镜位置 |
|---|---|---|---|
```

Rules:

- `类型` must be one of `角色`, `场景`, `道具`.
- Extract named characters, stable role labels, explicit locations, repeated implied locations, and plot-relevant props.
- Do not invent asset IDs.
- Use conservative neutral labels such as `女主`, `男主`, `母亲`, `老板` when no name is given.
- `描述词` should be short visual or narrative descriptors separated with `、`.
- `出镜位置` should identify scene, shot, group, or quoted script cue.

## Storyboard Table

Output `## 分镜表` with exactly these columns:

```markdown
| 序号 | 画面描述 | 场景 | 关联资产名称 | 时长 | 景别 | 运镜 | 角色动作 | 朝向 | 空间关系 | 情绪 | 台词 | 音效 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
```

Rules:

- Follow the script order exactly.
- Do not add plot events beyond the script or confirmed adaptation.
- Do not omit dialogue; copy existing dialogue verbatim into `台词`.
- Every row needs a scene.
- Visible characters and important props must appear in `关联资产名称`.
- Start `角色动作` with `(开篇)` or `(承接上镜:...)`.
- Maintain facing direction and spatial relation within the same scene.
- Use `朝向` for character facing. Use `—` for empty shots or object-only shots.
- Use `空间关系` for multi-character shots. Use `—` for single-character or object-only shots.
- Estimate dialogue shot duration from line density: roughly 4 chars/sec for anger, 3 chars/sec for normal speech, 2 chars/sec for sadness/weakness/whisper, plus about 1 second.
- Keep non-dialogue shots usually 6 seconds or shorter.
- Use only concrete sound sources in `音效`: environment, action, foley, and dialogue. Avoid mood-score words unless requested.

## Video Groups

After the storyboard, output `## 视频组列表`.

Grouping rules:

- Build groups in storyboard order.
- Each group must be 4-15 seconds.
- Group continuous shots in the same scene and dramatic beat.
- If one shot exceeds 15 seconds, split it into timed beats while preserving dialogue order.
- Do not create groups shorter than 4 seconds unless the user explicitly requests very short clips.
- Restart each group's internal timecode at `[0s]`.
- Use exact internal ranges such as `[0-2.5s]`, `[2.5-5s]`, `[5-8s]`.
- Preserve scene, costume, wound, prop, emotional, and spatial continuity across groups.
- Use continuity phrases such as `承接上组状态`, `延续本场左右基线`, and `尾帧承接下组` when helpful.

Format every group like this:

```markdown
### 视频组1
画面风格和类型: 真人写实, 都市写实摄影，电影风格，自然光照，极致细节

场景: 场景名称
角色：角色A、角色B
道具：道具A、道具B

运镜+画面：[0-2.5s]
画面：...
运镜：...
声音：...

[2.5-5s]
画面：...
运镜：...
声音：... 台词（情绪）：角色A："原文台词"

其他需求：面部五官清晰稳定不变形，同一角色全程外貌一致，人体结构正常比例自然，动作连续自然不跳帧，无模糊无重影，无字幕无文字，无背景音乐。
```

Prompt rules:

- `画面风格和类型` should combine the requested art style with practical image-generation descriptors.
- `场景` must be a concise location name.
- `角色` lists only visible or audibly speaking characters.
- `道具` lists plot-relevant visible props; use `无` when there are none.
- Every timed beat must include `画面：`, `运镜：`, and `声音：`.
- `画面` should describe visible action, composition, screen position, expression, body movement, and continuity state.
- For multi-character scenes, establish or preserve a left/right baseline.
- Use generation-friendly camera language such as `中景`, `近景`, `偏紧近景`, `极近特写`, `远景`, `微距特写`, `Dolly In`, `Dolly Out`, `Truck`, `Orbit`, `Rack Focus`, `Tilt Up`, `Crash Zoom`, `手持微晃`, `固定`, `深焦`, `浅焦`, `长焦压缩空间`.
- Describe lighting only when it affects the image: `暖黄侧光`, `冷白日光灯`, `手机蓝光`, `台灯光圈`, `浮尘`, `汗珠`.
- Dialogue format: `台词（情绪）：角色："台词"` or `台词（续，情绪）：角色："台词"`.
- When a beat is mainly the listener's reaction, keep continuing speech in `声音` and describe the listener's reaction in `画面`.
- End every group with the `其他需求` line unless the user asks for different technical constraints.

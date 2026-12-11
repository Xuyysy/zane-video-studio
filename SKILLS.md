# 原版项目索引

## 高星原版｜真实 B-roll 规划与检索（2026-12-11）

优先复用已有 [OpenMontage](https://github.com/OpenMontageInc/OpenMontage)（本次约87k）：
- [B-roll planning](https://github.com/OpenMontageInc/OpenMontage/blob/main/skills/creative/broll-planning.md)
- [Documentary asset director](https://github.com/OpenMontageInc/OpenMontage/blob/main/skills/pipelines/documentary-montage/asset-director.md)：direct_clip_search快速多源搜索与人工视觉匹配，或corpus_builder + clip_search的CLIP候选检索。
- [Documentary edit director](https://github.com/OpenMontageInc/OpenMontage/blob/main/skills/pipelines/documentary-montage/edit-director.md)：实际镜头编排及节奏。

本次已读取上述原版文件，具体版本的工具实际可用性仍待Dot验证。以访谈原声替代上游旁白，不强制生成视频或调用付费API，来源逐项核验。AutoClip负责原声选段，HyperFrames/Remotion/FFmpeg负责真实音画组合。高星[MoneyPrinterTurbo](https://github.com/harry0703/MoneyPrinterTurbo)仅为素材搜索备选；不引入低星AutoBroll作为必需依赖。先验证一条实际样片。

## 高星优先的原版模板入口（2026-12-11）

优先以下已在项目工具库中的高星项目及官方模板，不新增重复工具：
- [OpenMontage](https://github.com/OpenMontageInc/OpenMontage)（约87k）：直接读 [Short-form](https://github.com/OpenMontageInc/OpenMontage/blob/main/skills/creative/short-form.md)、[Podcast Script Director](https://github.com/OpenMontageInc/OpenMontage/blob/main/skills/pipelines/podcast-repurpose/script-director.md)，用于开头、节奏、选段、传播潜力评估；上游具体统计数字须独立核实，不当作本账号真实数据。
- [HyperFrames](https://github.com/heygen-com/hyperframes)（约98.6k）：[官方 Catalog](https://hyperframes.heygen.com/catalog) 与 [原版组件发现指南](https://github.com/heygen-com/hyperframes/blob/main/skills/hyperframes-registry/references/discovery.md)，实际选择并复用合适组件。
- [Remotion](https://github.com/remotion-dev/remotion)（约78.9k）与[官方Skills](https://github.com/remotion-dev/skills)（约9.1k）：[官方Elements](https://www.remotion.dev/docs/elements)，许可合规时复用。
- [AutoClip](https://github.com/zhouxiaoka/autoclip)（约23.8k）：原版访谈高光选段、候选筛选与剪辑能力。

星数为本次查询近似值，非效果证明。以下旧章节中的三个小型社区项目仅备选，不再强制使用。优先以原有工具库验证实际钩子模板，不为高星引入不适合的项目；上游最新文档如与已固定版本不兼容，记录版本差异并使用适配版本。禁止启用自动发布及新增费用。

## 最新原版钩子及短视频模板入口（待Dot实际应用验证）

- [HyperFrames 官方 Catalog](https://hyperframes.heygen.com/catalog)：原版可复用组件，优先按实际主题使用 Camera Punch-In、Editorial Emphasis、Freeze-Frame Dressing、Count-Up Stat Card、Data Chart 等；以单项官方文档的实际命令为准。
- [Video Agent Skills 原版](https://github.com/Melvynx/video-agent-skills/tree/main/skills/studio-script)：MIT，直接读取 [22种钩子公式](https://github.com/Melvynx/video-agent-skills/blob/main/skills/studio-script/references/hooks.md) 和配套评分/脚本规则，复用结构，不复制作者文案。
- [Vyral Viral Hooks](https://github.com/vyralcontent/content-skills/tree/main/skills/viral-hooks) 与 [Viral Short Form](https://github.com/vyralcontent/content-skills/tree/main/skills/viral-short-form)：MIT，三层钩子、叙事模板及检查清单，优先直接读取本地原版Markdown，不依赖外部付费研究服务。
- [Remotion 官方 Elements](https://www.remotion.dev/docs/elements)：使用许可适用的原版组件。
- [Remotion Shorts Skill](https://github.com/social-media-skills/remotion-shorts-skill)：MIT社区项目，优先复用适配的原版 hook/stat/quote 场景及检查方法；Remotion本身许可证另核实。禁止使用自动发布模块及外部API。

以上是已查证的原版入口，不代表已在Dot云端安装或完成制作验证。执行时记录真实固定版本/commit、许可、使用的模板和输出预览，不自研重复钩子库；按WORKFLOW实际对比开头。

## 最新必测原创视觉工具（尚待Dot实际验证）

- [HyperFrames](https://github.com/heygen-com/hyperframes)：Apache-2.0，原版README/官方Skills；免费云端CLI渲染优先，不购买托管服务。
- [Remotion](https://github.com/remotion-dev/remotion) 与 [官方 Agent Skills](https://github.com/remotion-dev/skills)：使用原版，先核对固定版本[许可](https://github.com/remotion-dev/remotion/blob/main/LICENSE.md)，仅在免费资格范围内实际渲染。
- [Manim Community](https://github.com/ManimCommunity/manim)：MIT，原版官方文档及CLI，解释性动画。
- [Motion Canvas](https://github.com/motion-canvas/motion-canvas)：后续备选，不属首轮强制三项。

依WORKFLOW最新门槛，首轮三项各实际渲染与选题相关的原创场景，首条成片至少使用一个新引擎。以上是已确认的上游入口，不表示已安装、已固定版本或已测试；Dot执行时记录实际固定commit/版本、许可、真实运行证据，不自建替代项目。

固定上游提交，保留原版源码、许可证及 Skill，不自研替代品。仅按需初始化子模块。

| 原版项目 | 固定提交 | 角色 |
|---|---|---|
| [autoclip](https://github.com/zhouxiaoka/autoclip/tree/dff692f680a611ddbf6e728834df173ed1f05e0c) | `dff692f680a6` | 默认剪辑引擎：零 Key ingest/render |
| [hotclip](https://github.com/xixihhhh/hotclip/tree/af2fbabd0cc92c164df3ce908a9b49f4638765ee) | `af2fbabd0cc9` | 辅助拼接、QA、剪映；无 LLM 工具优先 |
| [VideoLingo](https://github.com/Huanshere/VideoLingo/tree/d2d5a046d97526ae4950294cc5663ad520b22f52) | `d2d5a046d975` | 翻译备选；默认由 Dot 翻译 |
| [yt-dlp](https://github.com/yt-dlp/yt-dlp/tree/518fb6b14aceebb8c674a93946150ae71ff01b06) | `518fb6b14ace` | 授权下载 |
| [faster-whisper](https://github.com/SYSTRAN/faster-whisper/tree/6cb639e70786aea42b9233006ae60eaf07190bdb) | `6cb639e70786` | 语音识别备选 |
| [whisperX](https://github.com/m-bain/whisperX/tree/8d8e43bf3698dd1df4b011c0f1a8dd1d468ae365) | `8d8e43bf3698` | 对齐备选 |
| [pyvideotrans](https://github.com/jianchang512/pyvideotrans/tree/0ca3bb1f835a300a1aa011a2741236a733c9ffc9) | `0ca3bb1f835a` | 扩展能力 |
| [FireRed-OpenStoryline](https://github.com/FireRedTeam/FireRed-OpenStoryline/tree/c9e945215586f45c12a61c1951ee9a8e9c43a027) | `c9e945215586` | 扩展能力 |
| [OpenMontage](https://github.com/OpenMontageInc/OpenMontage/tree/d56b9ab8d55af571f53b13f74257dd8e2929bc74) | `d56b9ab8d55a` | 原版零 Key 高级包装 |
| [open-edit](https://github.com/veedstudio/open-edit/tree/9dc3ca0f6584121f1a089c0488d925c1358cb8a7) | `9dc3ca0f6584` | 扩展能力 |
| [FFmpeg](https://github.com/FFmpeg/FFmpeg/tree/a08586ab61540afbf523538f6896af8969a22483) | `a08586ab6154` | 媒体处理 |
| [pyJianYingDraft](https://github.com/GuanYixuan/pyJianYingDraft/tree/1e228479dda361e312e85f6037002346cf6dca9a) | `1e228479dda3` | 剪映工程备选 |

原版 Skill：[AutoClip](https://github.com/zhouxiaoka/autoclip/blob/dff692f680a611ddbf6e728834df173ed1f05e0c/skills/autoclip/SKILL.md)、[HotClip](https://github.com/xixihhhh/hotclip/blob/af2fbabd0cc92c164df3ce908a9b49f4638765ee/skills/hotclip/SKILL.md)。其他项目按其原版 README、CLI 或 API 使用；不是所有项目均有原生 Skill。HotClip 为 AGPL-3.0，独立调用仍须遵守适用许可证。未执行的工具不得宣称已运行。

默认流程见 WORKFLOW.md。使用原版 AutoClip 零 Key Skill，不要求购买 API。保留所有原版引用，未实测模块按需验证。

## 自主选用工具库（最新规则）
所有列出的项目及原版 Skills 都是可选能力，不强制串联。Dot 自主研究、下载、安装和组合可信的免费/开源工具或现有云端能力；必要时自主编写轻量代码。选择最适合素材的技术路径，保留原版来源、版本与真实执行证据。稳定有效的新工具可补充本索引。无需调用未选用的项目。

## 发布工具候选（未安装、未验证）
见 [发布工具选型与实施交接](records/publishing-setup.md)。两个上游原版作为待评估候选，不计入已安装子模块，不强制使用；优先合规官方途径；真实实测后才更新为已验证能力。真实实测后才更新为已验证能力。

## 发布工具状态
自动上传开发已取消，发布工具仅为历史参考，不再安装或调试。

# 原版项目索引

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

## Mandatory production chain
See WORKFLOW.md: yt-dlp → Faster-Whisper → AutoClip → HotClip → OpenMontage → FFmpeg. All six must execute on the same task. HotClip and OpenMontage may run on Dot cloud, not optional skips. Use original upstream skill and exact tool schemas; no API-dependent paths. Record actual execution evidence.

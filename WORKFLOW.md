# Dot 主导 · 六项目必用 · 全云端 · 零额外模型 API

适用：YouTube / X 最新商业、科技、AI、访谈、播客。只处理明确允许公开任务记录、字幕、画面和成品的授权素材。公开仓库禁止密钥、Cookie、私密链接、原始长视频提交。

## 强制执行规则
每个完整视频任务必须实际调用下列六个原版项目，使用其真实输出参与最终成片；源码引用、安装、--help、单独演示或仅阅读 Skill 都不算生产执行。GitHub Actions 优先；若步骤失败或缺少能力，Dot 在自身云端电脑实际执行原版工具，继续后续步骤。Dot 无法执行才可委派 Codex Cloud；不要求用户本地安装或付费模型 API。不能自动把失败变成成功，不能以 FFmpeg 替代其他五项必用能力。若仍无法执行，交付已完成产物并标注任务 blocked，而非完整完成。

## 六项目串联与证据
| 顺序 | 项目 | 必须用于同一生产任务 | 证据 |
|---|---|---|---|
| 1 | yt-dlp | 下载合法授权视频（YouTube/X） | 真实源 SHA-256、媒体信息 |
| 2 | Faster-Whisper | 原版模型实际转写，生成真实时间轴 | source.srt、模型与运行日志 |
| 3 | AutoClip | 原版 ingest、外部选片计划、零 Key render | project_id、render.json、MP4、封面、发布包 |
| 4 | HotClip | 原版无 LLM 的 stitch_segments 或 export_jianying；优先同时完成剪映草稿及 shot manifest | MCP 返回、草稿/manifest/拼接产物；接入同一素材或剪辑计划 |
| 5 | OpenMontage | 原版 source-footage/edit pipeline，以 AutoClip/HotClip 产物为输入，执行真实包装或画面编辑及审查 | pipeline manifest 名、实际渲染文件、决策与 QA 记录 |
| 6 | FFmpeg | 对最终 OpenMontage 产物执行媒体规范化或最终封装，ffprobe 检查 | 最终 MP4、probe JSON |

## Actions + Dot 实际交接
1. Dot 搜索热点、核对发布时间和事件、作者、版权授权。读取 SKILLS.md 和原版 Skill。写 requests/current.json（stage=prepare，参考 example.json）；main 推送触发 Actions 或手动执行。原版 yt-dlp 下载、Faster-Whisper CPU 实际转写、AutoClip ingest 抽帧；取得 source.json/source.srt/keyframes。若平台拒绝下载，不绕过限制；使用授权副本。
2. Dot 阅读真实完整字幕与关键帧，做选片、中文翻译、术语核查、标题封面及发布文案。写入原始时间轴上的双语 SRT 和 AutoClip 原版 ExternalRenderPlan，禁止编造时间戳、歪曲观点。
3. 写 requests/current.json（stage=render，参考 render.example.json），保留 SHA-256；Actions 重新下载并核对源 SHA-256，调用 AutoClip ingest --srt 与 render --plan（零 LLM 调用）。获取实际产物；原版发布包只是中间包，不得标记完整完成。
4. Dot 读取 AutoClip/HotClip 原版 Skill，使用同一授权媒体与切片计划。HotClip 以实际 MCP tools/list 核对 schema，调用 stitch_segments 和/或 export_jianying，再调用 export_shot_manifest（可用时），优先输出可迁移剪映草稿。禁止使用需要 LLM API 的 clip_video/detect_highlights；只使用无 LLM 接口。先尝试 Actions 能力；当前尚未有生产 HotClip Action，故立即由 Dot 云端执行，不假装 Actions 已实现。
5. Dot 初始化 OpenMontage 固定子模块，阅读 AGENT_GUIDE.md、原版 pipeline_defs 与逐阶段导演 Skill，运行 make setup（如需），检查 registry 的真实工具。选择原版 source-footage/edit 适用 pipeline，使用上一步真实 MP4 或 manifest，完成实际包装/渲染与原版 QA；不调用付费 provider。按原版要求记录选择、保留必要审批；如需用户审批则状态 waiting_approval。当前 OpenMontage 生产阶段由 Dot 云端执行，Actions 的 demo 仅测试能力。
6. Dot 调用原版 FFmpeg 对最终视频执行媒体封装或规范化并用 ffprobe 核对音视频、时长、分辨率等；核查真实画面、字幕、原声、事实与版权。产物包含最终 MP4、字幕、封面、标题、来源与发布文案；如封面或草稿需要调整则保留最终一致版本。成片交用户审核，不自动发布。
7. 为每个任务填写 records/task-evidence.example.json 的副本，六个项目必须全部 verified，且最终 MP4 与实际 QA、产物可访问链接齐全，才可标 completed。失败记录实际日志、环境、下一步；不得虚构。Dot 无法跨应用读取产物时使用用户授权的实际文件交接，不宣称自动连通。

## 运行约束
GitHub Actions 无法自己调用 Dot；Dot 需要连接 GitHub，实际读取状态及产物并继续。无额外模型 API 不代表无限云端资源。当前 Actions 自动化只覆盖 prepare/render，HotClip/OpenMontage/最终 FFmpeg 为 Dot 接续任务。尚未实测 Dot 云端依赖安装或跨环境文件交接，不能保证端到端无人值守。

## 跨聊天与多项目同步
先执行 [SYNC.md](SYNC.md)，从 [records/INDEX.json](records/INDEX.json) 定位任务；每个真实阶段结束立即持久化，不依赖聊天历史。保持其他项目独立。

## 基础版实际执行（2026-12-10）
优先完成可运行最小闭环，不新增框架或高级功能。现有 render Action 在 AutoClip 后调用 scripts/postprocess.sh：HotClip 原版 stitch_segments（响度规范化）→ OpenMontage 原版 ShowcaseCard（标题包装）→ FFmpeg 最终封装及 ffprobe → HotClip 原版 export_jianying。成品在 final/，AutoClip 初始发布包仅为中间产物。若该 Action 失败，由 Dot 接续实际原版工具；不能标完成。OpenMontage 完整多阶段高级 pipeline 与可编辑独立字幕留待后续优化，基础版仅调用其实际包装工具。剪映草稿引用云端绝对路径，下载后需要重新关联 final.mp4；当前未验证剪映客户端实际导入。Actions 成品保留 14 天，长期保存仍待用户允许的存储位置。先按单任务串行运行，不改 requests/current.json 单槽架构，遇到正在运行的任务不覆盖。

用户入口为私有 Notion 视频任务总表：仅链接/可选备注由用户填；Agent 查询待处理行，去重、确认授权、分配内部任务 ID、映射 Notion 自动编号、更新状态与成品链接。Notion 页面 ID 不写入公开 GitHub，私有同步页保留实际定位信息。没有自动监听时由 Dot/ChatGPT 主动读取；只有实际交付才标已交付，用户确认发布才标已发布。

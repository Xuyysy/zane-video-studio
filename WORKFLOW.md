# Dot 主导的纯云端 AI 视频剪辑

目标：最新商业、科技、AI、访谈、播客的授权素材 → 国内平台中文短视频。仅使用原版高星项目能力，无额外模型 API，无本机安装。Dot 为主 Agent，Codex Cloud 为可选备援，GitHub Actions 为主要执行环境。

## 生产步骤
1. Dot 搜索 YouTube/X 最新内容，核对发布时间、原作者、事件与使用许可。仅允许公开任务、字幕、关键帧及成品的素材进入本公开仓库。
2. 读取 SKILLS.md 和 AutoClip 原版 skills/autoclip/SKILL.md 的零 API Key 配方。写入 requests/current.json（stage=prepare，参考 example.json），推送 main 触发 Actions，或网页手动运行。原版 yt-dlp 下载；原版 AutoClip ingest（使用本地 ASR）转写、抽帧。取得 source.json、source.srt、关键帧。若下载被拒绝，不绕过平台限制。
3. Dot 阅读真实完整字幕及关键帧，完成高光筛选、中文翻译、专业术语核查及发布文案。生成源视频时间轴上的双语 SRT 和 AutoClip 原版 ExternalRenderPlan（clips/start/end/title/hook/cover_title/caption/tags、platforms、template 可选）。严禁捏造时间戳；保留原声，默认不配音。先检查选片上下文与许可。
4. 写入 requests/current.json（stage=render，参考 render.example.json），保留源 SHA-256；Actions 重新下载、验证 SHA-256，调用原版 autoclip ingest --srt 和 autoclip render --plan。AutoClip 原版生成竖屏成片、封面、发布包。字幕用宿主翻译的源 SRT，而非内部 LLM 翻译；实际字幕布局须审片确认。
5. 获取 Actions artifacts，检查真实成片、音画同步、双语字幕、构图、封面、事实、版权、发布包完整性。若部分产物缺失或未能检查，明确报告。人工确认后发布，不自动发布。
6. 记录实际 run ID、结果、可公开产物和下一步，不公开秘密或原始长视频。

## 工具优先级
AutoClip 原版零 Key ingest/render 为默认。OpenMontage 原版零 Key pipeline 用于复杂包装；HotClip 原版无 LLM 工具用于辅助构图、拼接、质检、剪映草稿（运行前验证）。其他原版项目按需使用。禁止默认启用需模型 API 的功能。Codex Cloud 仅在 Dot 无法完成任务时启用。无需本地安装、无需配置 Codex 才能启动 Actions。

## 边界
Dot 需要连接 GitHub 才能访问/写入仓库，尚未在实际 Dot 环境验证。Actions 无法自动调用 Dot 或 ChatGPT；两阶段由 Agent 交接。公开日志和附件可见，模型下载、网络、CPU、时限及额度可能限制任务。未验证的功能不标记完成。
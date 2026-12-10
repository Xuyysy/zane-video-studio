# 对话驱动海外视频剪辑

目标：最新 AI、商业、科技、访谈和播客 → 中文短视频。只用原版工具。

1. 搜索 YouTube/X 原始内容，核对发布时间、事件时间、原作者、选题价值、许可。
2. 用户确认素材可处理、翻译、公开生成物后，用原版 yt-dlp 获取；云端下载被拒绝则使用合法副本，不绕过限制。
3. HotClip 原版 CLI 转写、筛选高光、竖屏构图、渲染、QA。保留时间戳、禁止捏造。
4. VideoLingo 原版 HTTP API 对切片翻译并生成双语字幕，默认不配音。检查专业术语、人物观点和上下文。失败不能标记完成。
5. 查看 Actions run 日志、下载成品 artifacts。人工审片后生成真实标题、封面文案、简介和来源。禁止自动发布。
6. 记录 run ID、状态、产物和待处理问题；公开仓库不能记录秘密、私人素材或私人链接。

## 执行

Actions → Authorized video clipping → Run workflow，或将已获授权的公开素材任务写入 requests/current.json（参考 example.json）；仅 main 推送触发，不使用 PR 运行秘密。公开仓库的日志和 artifacts 可能对其他人可见，不能用于保密内容。须先配置 LLM_API_KEY secret、LLM_BASE_URL 与 LLM_MODEL variables。转录文本会发送给配置的 LLM 服务。默认最多 3 条切片。云端 CPU、时限、磁盘和下载限制可能导致失败。

AutoClip、OpenMontage、FireRed、Open-Edit、WhisperX、剪映工程等按原版文档选用；当前默认自动化只接入 yt-dlp、HotClip、VideoLingo、FFmpeg。保留源码引用不等于已部署或注册。
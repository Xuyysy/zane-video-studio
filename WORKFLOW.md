# 纯云端、无额外模型 API 的海外视频剪辑

## 入口与职责

Dot 云端发现热点和协调任务；ChatGPT/Codex Cloud 使用订阅内推理完成内容理解、选片、翻译、标题和审核；GitHub Actions 在标准云端 runner 执行原版 yt-dlp、Faster-Whisper、FFmpeg。保留所有原版子模块，但不强制每次使用全部。原版 AutoClip/HotClip/VideoLingo 等需要 LLM API 的模式不作为默认流程。不要用 ChatGPT 会话 Cookie 或订阅身份冒充 API。

## 两阶段执行

1. 研究 YouTube/X 原始内容，核对发布时间、事件日期、作者与素材使用许可。明确允许公开任务、字幕与剪辑结果。未授权不下载或再发布。
2. 将公开授权 URL 和两个许可字段写入 requests/current.json（参考 requests/example.json），stage=prepare；通过 main 推送或手动运行 Actions 触发。原版 yt-dlp 下载，Faster-Whisper CPU 转写。仅上传 transcript.json（含源媒体 SHA-256、时长及逐段时间轴），不上传原视频。若下载被拒绝，不绕过限制。
3. 读取真实 transcript.json。ChatGPT/Codex Cloud 选 1–3 个有完整上下文的片段，逐句翻译；render 计划使用原始秒级起止时间，字幕用相对于原视频的时间，保留原声。必要时进一步审查画面，无法查看则明确说明。把 render 计划写入 requests/current.json（参考 requests/render.example.json）；避免相同内容重复提交，可手动 Run workflow。
4. Actions 重新下载同一源，核对媒体 SHA-256；调用 FFmpeg 按计划裁切并烧录双语字幕，默认保留完整画面置于 9:16 画布（不声称具有人物跟踪）。输出 MP4、独立 SRT、FFprobe 结果。若媒体变动，拒绝渲染，重新准备转录。
5. 读取真实 Actions 运行状态与 artifacts，审片、检查翻译准确性、音画同步、画面和来源标注；生成标题、封面文案、发布简介。默认不自动发布。只有验证产物后才标完成。

## 云端限制

需要先在 Codex 网页端创建并发布连接本仓库的 Cloud environment；Dot 可向该环境派发任务（取决于账号权限）。Actions 不会自动访问 ChatGPT 对话，也没有订阅模型 API。人工或 Agent 需要在两阶段之间实际交接转录文件和剪辑计划。公开仓库的日志、文件和 artifacts 可见，不能处理保密内容。云端下载、CPU、时限、磁盘及额度均可能限制任务。未经实际测试的模块不标记可用。

原版 Skills 参考 SKILLS.md。现有两阶段工作流只有薄调用层，不是自研剪辑模型或新编辑器。
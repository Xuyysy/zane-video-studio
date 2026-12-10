# Zane Video Studio

海外商业、科技、AI 内容的纯云端对话式剪辑仓库。复用固定版本的原版开源项目，不开发独立工作台，不要求本机安装软件或购买额外模型 API。

- [WORKFLOW.md](WORKFLOW.md)：唯一当前执行规范
- [SKILLS.md](SKILLS.md)：原版项目及 Skills 索引
- [AGENTS.md](AGENTS.md)：Codex Cloud 入口
- [Actions](https://github.com/Xuyysy/zane-video-studio/actions)：实际执行及产物

公开仓库仅处理获授权且允许公开任务文件、转录文本与成品的素材；不提交密钥、Cookie、原始视频或私人链接。每次发布前人工审核。
完整生产必须实际执行 yt-dlp、Faster-Whisper、AutoClip、HotClip、OpenMontage、FFmpeg 六个项目。Actions 无法完成的阶段由 Dot 云端继续；[执行证据模板](records/task-evidence.example.json)。

## 跨聊天恢复
新聊天先读取 [SYNC.md](SYNC.md) 和 [任务索引](records/INDEX.json)，再按 [WORKFLOW.md](WORKFLOW.md) 执行；项目 ID 固定为 `zane-video-studio`。

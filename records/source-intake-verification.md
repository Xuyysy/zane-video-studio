# 原片接入与失败分流

## 以后直接复用
1. 分开记录剪辑／公开使用授权与文件获取方式。优先复用项目已有合规原片、权利方原始交付文件或其明确提供的正常下载链接。不要把在线播放当作可下载。
2. 对允许下载的官方直链，使用正常 HTTPS 下载到项目临时目录中的 `.part` 文件，确认 HTTP 成功后再验收；不要在日志公开带签名链接或凭据。aria2 仅在权利方允许、有可用直链时用来续传。Streamlink 仅针对该来源明确允许保存的公开流，不作为挑战、付费墙、媒体拒绝的绕路。
3. 实测可复用的本地验收：`bash scripts/verify-source.sh PATH --decode`。需要同时有非封面视频、音轨、有效时长，记录 FFprobe 读数、全片解码结果和哈希；再与权利方给定时长/哈希核对。全解码不能证明文件没有被截短；分辨率也不能单独证明未放大。校验通过后再改名、登记进私有素材目录。禁止把媒体或凭据提交仓库。
4. 对来源允许的 yt-dlp 测试，隔离 stable/nightly，从官方 GitHub Release API 选对应资产并验证 SHA-256。记录 yt-dlp、Deno、内置 EJS、FFmpeg/FFprobe 版本。使用 `--ignore-config --no-cache-dir --no-playlist --socket-timeout 12 --retries 0 --extractor-retries 0 --js-runtimes deno:/path/to/deno --list-formats` 测元数据；未遇访问控制且成功列出格式才做有限媒体探针。网页、播放器格式、媒体传输三阶段分开记。发出日志前删掉凭据、URL 查询和代理配置。

## 2026-12-12｜VID-20261212-001
- 官方资产 SHA-256 三项通过，版本实测：稳定版 2026.12.06；nightly 2026.12.10.232943；Deno 2.9.9 单独自检通过；两版日志均有 EJS 0.9.0 和 Deno；FFmpeg / FFprobe 7.1.6。
- YouTube 普通网页 HTTP 200。两版都到播放器 API 请求，但以同一登录/反机器人提示退出 1，未列出可用格式、未发本轮媒体下载请求。这与先前一次格式可见、媒体探针收到 HTTP 403 是不同失败阶段；无法推断 403 背后的具体策略。
- The Economist 第一方视频页 HTTP 402；[官方节目页](https://shows.acast.com/theintelligencepodcast/episodes/an-interview-with-bill-gates)提供播客及视频页入口，不是授权视频原片直链。未找到可替换完整原片。停止尝试访问受限入口，不取浏览器凭据，不换代理规避。
- 本地验收脚本已对自生成的有声短片完整解码通过，并正确拒绝无音轨样本；已授权备用原片通过元数据与哈希检查：1920×1080 H.264，AAC，5641.670 秒（该调用未全片解码）。
- 本记录没有声称找到能下载该 YouTube 原片的方法。

官方参考：[EJS](https://github.com/yt-dlp/yt-dlp/wiki/EJS) · [FAQ](https://github.com/yt-dlp/yt-dlp/wiki/FAQ) · [已知问题](https://github.com/yt-dlp/yt-dlp/issues/3766)。

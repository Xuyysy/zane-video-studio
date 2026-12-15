# 授权素材获取｜可选工具库

这不是自动下载流程。只处理有使用依据且平台允许以当前方式取得的素材；优先权利方交付的 MP4 或官方下载入口。可浏览、格式列表可枚举与成功取得媒体文件是三件不同的事。

| 原版 | 项目定位 | 2026-12-15 核验 |
| --- | --- | --- |
| [yt-dlp](https://github.com/yt-dlp/yt-dlp) | 首选可选 CLI，不是强制依赖 | 官方 2026.12.12 发布文件 SHA-256 与官方清单一致；自制 HTTP MP4 取回及 FFmpeg 解码通过 |
| [yt-dlp EJS](https://github.com/yt-dlp/ejs) | yt-dlp 的 JavaScript 脚本包，不是独立下载器 | 官方包内置 0.9.0，运行日志确认已识别；不据此认定 YouTube 下载通过 |
| [Deno](https://github.com/denoland/deno) | EJS 推荐运行时，可选 | 原版文档核验；本次使用已安装的 Node 24.24.0，无需再装 Deno |
| [Cobalt](https://github.com/imputnet/cobalt) | 媒体下载服务，可按需评估自托管 | 仅审阅原版，未部署；不转交私人链接、登录凭据或受限素材给公共实例 |
| [Lux](https://github.com/iawia002/lux) | Go 命令行备选 | 仅审阅原版；遇到明确拒绝不切换工具重试 |
| [pytubefix](https://github.com/JuanBindez/pytubefix) | Python 程序集成备选 | 仅审阅原版；不用于绕过明确的登录、限流或访问限制 |

隔离环境安装，首选校验过的官方发行文件。参考 [EJS 官方配置](https://github.com/yt-dlp/yt-dlp/wiki/EJS)；若机器已有支持版本的 Node，可显式启用，不必重复安装另一套运行时。FFmpeg/FFprobe 用于检查真实取得的本地文件：

```sh
ffprobe -v error -show_entries 'stream=index,codec_type,codec_name,width,height,r_frame_rate:stream_tags=language:format=duration,size' -of json source.mp4
ffmpeg -v error -xerror -i source.mp4 -f null -
```

### 验收和停止条件

- 记录获取方式、工具版本、退出状态、下载前后的权限状态；仅在字节实际落盘后记录画质、音轨、时长与哈希。原声音轨须核实具体语种与说话者，不能只看容器标签。
- 自制 HTTP 对照文件基线：1920×1080、30 fps、H.264 + AAC、2 秒、取回字节的 SHA-256 与源文件一致，完整解码通过。这验证通用传输和解码，不验证任何平台的访问权限。
- 真实平台复测遇网页 429 和登录验证，测试停止，未取得媒体。若出现明确拒绝、要求验证或限流，不换客户端、网络或服务继续访问；转由权利方提供当次授权的文件、明确可下载的直链或平台允许的官方导出。
- 不在公开 Actions 上传账号凭据、授权证明、媒体原片或私有声音参考。不自动发布，不新增付费 API。

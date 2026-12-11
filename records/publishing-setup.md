# 双平台发布工具选型与实施交接
状态：approved_for_evaluation（用户已同意研究和按需配置；尚未在Dot环境安装、登录、测试或启用）
范围：仅视频号、小红书，B站手动。依据最新WORKFLOW.md及私有Notion首条完整成片、封面、双平台文案的批次审批。
## 原版候选（2026-12-11核对上游文档）
- [social-auto-upload](https://github.com/dreammis/social-auto-upload/tree/ea113097bd14956975129f0008ecccd221d02218) MIT，GitHub 17447 stars；上游README声明两平台视频及定时发布、CLI和Skill，安装文档包含Linux/macOS环境。优先评估其可合规使用的功能，不默认安装。其安装文档依赖patchright浏览器，必须核查浏览器自动化实现与平台规则的兼容性。
  - [总入口Skill](https://github.com/dreammis/social-auto-upload/blob/ea113097bd14956975129f0008ecccd221d02218/skills/social-auto-upload/SKILL.md)
  - [视频号Skill](https://github.com/dreammis/social-auto-upload/blob/ea113097bd14956975129f0008ecccd221d02218/skills/tencent-upload/SKILL.md)
  - [小红书Skill](https://github.com/dreammis/social-auto-upload/blob/ea113097bd14956975129f0008ecccd221d02218/skills/xiaohongshu-upload/SKILL.md)
  - 上游视频号Skill明确短标题、描述、话题、封面、草稿、定时参数；小红书独立登录/检查/视频上传。按原版真实帮助确认参数，勿猜测。上游功能不代表真实账号可用。
- [MatrixMedia](https://github.com/hanliang97/MatrixMedia/tree/bae502ab8bef78488fd477c137ef4096b5e2c222) GPL-2.0，GitHub 1976 stars；Electron/CLI/HTTP/MCP，文档声称两平台发布、账号和历史查询。视频号CLI扫码、小红书需GUI首次登录；README列Windows/macOS/CLI，不保证Linux云端适配。README存在小红书规避自动化检测的功能说明，不得启用此功能或同类路径。仅考虑平台明确允许的正常方式，否则排除。
- 官方后台备选：视频号助手 https://channels.weixin.qq.com/；小红书创作服务平台 https://creator.xiaohongshu.com/。优先核验平台授权能力及规则，不能凭开源README推定允许自动化。
## Dot 执行任务
1. 实际读取上游对应版本说明、许可证、依赖和安全相关代码，比较官方/获准路径、云端可用性、持久会话、双平台字段、状态回查、去重、维护成本；可自行另选更好的合规免费工具。只安装必要且安全的组件，隔离于生产剪辑和公开仓库。不得使用私有逆向API、验证码绕过或获取他人凭据。
2. 验证可持久私有环境、账号身份和正常登录入口，首次登录由用户亲自在安全界面完成。仅请用户必要扫码/验证，不要求Mac安装，不向公开仓库、Notion或日志写入账号凭据、会话文件。
3. 离线/只读验证Notion批次批准绑定、撤回、实际媒体文件、无来源URL及视频号无标点短标题校验、失败回查和唯一键去重。未获批准的清单不得上传或发布。
4. 首次真实测试使用下一批用户已审核批准的首条完整成片及文案，不额外发测试作品；若允许先存草稿则区分草稿、提交审核、定时、已发布。两个平台分别确认真实作品状态，遇登录异常/风控/授权不清停止。
5. 实测后才配置Dot自身可用的获批队列执行机制；核对每次审批、撤销、账号、去重和结果。保留现有每日选题任务，勿重复建立无关定时任务。按真实状态写回私有Notion。记录工具版本、执行环境、测试结果、限制和实际启用状态，不把登记、安装或help成功当成发布成功。

## 最新方案切换：Mac本地发布（2026-12-11）
用户已选择本地发布，云端工具选型保留为历史候选，不再是必需路径。优先官方Dot本地电脑连接，详见WORKFLOW最新节。用户报告此前小红书已扫码但回查登录失效、视频号云浏览器访问受限，social-auto-upload未安装；未实际上传或发布。下一步在已授权Mac正常浏览器中验证两平台访问和登录、私有成品传输及批次审批后的真实发布。当前状态 approved_for_local_setup，尚未实际连接Mac或启用发布，不能用旧登录记录代替本地实测。官方说明：https://help.openai.com/zh-hans-cn/articles/20001530-getting-started-with-your-dot 。

## 最新存储要求
Mac仅临时发布，不长期保存任何视频、封面、项目资料或平台统计。按当前单条从私有云端临时下载、上传核验及同步后立即清理自己创建的文件；失败/取消安全清理、云端可重取，避免全批下载和重复副本。验证实际清理，保留必要登录会话，不删除用户文件。仍待本地实测，非已实现功能。见WORKFLOW最新节。

## 72小时存储生命周期
改为本项目临时媒体与原始导出文件保留72小时，专用私有Library目录 /zane-video-studio/72h-media，文件首次生成/交付登记到期时间，轻量任务和统计长期保留Notion。Mac仍用完即删。执行与回查按WORKFLOW最新生命周期条款，不声称尚未验证的存储清理能力。

## 最新统一入口与合集
用户选择两个平台共用 Mac 上 ChatGPT 桌面应用内置本地浏览器的 Work 发布入口及一套批次工作流；优先核验官方浏览器连接和用户现有会话，实际访问受限则报告，不绕过。用户自行创建合集，Dot仅匹配已有合集；不存在则留空。当前小红书本地上传入口已核验、视频号用户能登录但Dot访问失败；统一接入与真实发布待验收。


## Mac Work 实际安装与接入检查（2026-12-11）

状态：未安装、未登录、未发布；此节只记录本次实际检查，不代表发布自动化已启用。

### 原版工具复核
- 首选后续安装候选为 [social-auto-upload](https://github.com/dreammis/social-auto-upload/tree/ea113097bd14956975129f0008ecccd221d02218)：MIT，GitHub 主线命令为 `sau`，当前主线版本号 0.1.0；README、安装说明、pyproject 与三个指定 Skill 均已逐份读取。pyproject 要求 Python >=3.10,<3.13，主线固定 Patchright 1.58.2；原版 macOS 安装流程为 `uv venv`、`uv pip install -e .`、`PLAYWRIGHT_DOWNLOAD_HOST=https://npmmirror.com/mirrors/playwright patchright install chromium`，再从 `conf.example.py` 复制 `conf.py`。不需要额外购买模型 API。
- 三个原版 Skills 当前均为 1.0.0：总入口 SHA `c9e6be269be02e09ac98625c4bcef309e523e5e9`，小红书 `c2a9a31539dd3f9db914e00bfd4e759a8c8c87fd`，视频号 `a52f5fdc43f5e62a0f394b1a3a487677f4e0fb4e`；本次已读取并按其命令流程核对。
- 原版字段差异：上游文档明确视频号支持定时、草稿、已有合集及横/竖封面；小红书文档确认登录、状态检查和视频上传，但未在该 CLI 文档列出视频封面、定时或合集参数，不据此宣称两平台都已覆盖所有验收项。代码包含 `utils/stealth.min.js` 并在浏览器上下文初始化时加载，实际启用范围与平台规则仍需安装后源码级复查。
- [MatrixMedia](https://github.com/hanliang97/MatrixMedia/tree/8130340d5f55e7e93d97f5dfc4ebb3020f543e3d) 最新可见版本 v0.15.7；macOS DMG、CLI、HTTP 与 MCP 能力覆盖面较宽，并列出视频号/小红书发布及统计。其许可证为 GPL-2.0，依赖 Puppeteer stealth，README 的真实 Chrome 模式明确以规避检测为目的；本项目不采用这一路径。
- [AiToEarn](https://github.com/yikart/AiToEarn) 为高星 MIT 项目（本次 GitHub API 显示 29,224 stars），但 MCP 发布要求 API Key，Skill 标为 Proprietary；当前没有核实零成本可用的发布渠道，故不接入。

### 实际环境与验收
- Work 可见 Apple Silicon Mac、macOS 27.2；Python 3.14.4、Node 22.22.2；无 `uv`、`sau`、`matrixmedia`。当前项目执行终端可写工作目录，但网络域名解析失败；在工作目录安装 uv 的 pip 尝试因 DNS 无法连到包索引失败。Homebrew 可执行，但 `/opt/homebrew/Cellar` 不可写，故未修改系统权限、未安装半成品。
- GitHub 与 Notion 已连接并可读；当前对项目 GitHub 的权限为 push，Notion 页面可写。本地 Chrome 可见且运行，ChatGPT、终端、访达可用。Library 直连列表可读（设置页虽显示 OpenAI Library 未安装）；文件操作限于本执行环境的工作目录，不能写入系统/用户其他目录。
- 小红书创作服务平台实际打开后停在短信登录页面，当前未登录。视频号助手网址被 Work 站点安全策略拦截；未使用其他浏览器、命令行、扩展或网络路径重试。
- 当前 Notion 任务总表中的视频任务仍待审核，没有可用于首次真实发布的获批批次。因此没有上传、保存草稿、设置排期或发布任何作品，也未测试封面、合集、数据采集、Mac 到期清理及平台到 Notion 的生产同步。Notion 项目页的本条技术状态同步会单独验证。

### 结论与恢复条件
当前优先安装候选仍为 social-auto-upload，但实际 CLI 与 Skills 尚未安装到 Mac；本次 Work 终端无法联网下载兼容 Python/依赖。恢复时需要具备可联网且可写的本地 Work 执行环境，再按上游文档安装并验证 `sau --help` 与两平台 `check`。小红书须由用户本人完成正常短信登录；视频号须由受支持的浏览器连接解除当前站点访问限制，禁止绕行。发布验收继续等待已获批正式批次；测试/上传不得用未批准素材代替。不得把浏览器入口可见、CLI 安装或命令启动误报为已发布。


## 本地按需发布环境安装记录（2026-12-11）

- 已在 Mac 项目目录安装上游 `dreammis/social-auto-upload`，版本 0.1.0，上游提交 `ea113097bd14956975129f0008ecccd221d02218`。
- 项目隔离环境：Python 3.12.16、uv 0.13.14、Patchright 1.58.2、Chromium for Testing 145.0.7632.6。
- 已将上游 `social-auto-upload`、`xiaohongshu-upload`、`tencent-upload` Skills 放入项目 `.agents/skills/`，并配置项目级运行说明及敏感文件忽略规则。
- 小红书和微信视频号的扫码登录已完成；两个平台的 CLI 登录状态检查均成功。Cookie 保存在本机受限权限目录，不提交仓库。
- 不启用定时轮询。用户明确告知需要发布时再人工触发本地流程。
- 未上传、排期或发布任何作品。现有 Notion 任务状态存在属性与页面内容不一致，且没有核实到已批准发布批次，需发布时先确认目标批次与平台现状。
- 交互式本机浏览器登录和状态检查已验证；普通受限执行环境启动 Chromium 曾崩溃，因此无人值守后台执行尚未验证。发布前应在当前 Mac 运行环境重新检查登录状态；若浏览器启动限制仍在，则须在该环境修复后再执行。
- 安装目录、版本、命令及限制见项目本地 README。



## Current authorization and execution rule (2026-12-11; supersedes earlier polling status)

- A direct user instruction `发布 <批次编号>` in the active Codex conversation authorizes only that exact batch; an approval checkbox in its configuration row remains an alternative authorization source. Do not request a second confirmation or fabricate a checkbox state.
- The dedicated publishing configuration table remains the sole source for batch ID/version, target platforms, accounts, scheduling limits, pause state, delivery links, and per-platform progress. Log the authorization source, batch ID, time, and version in its authorization record before execution.
- Automatic scheduled polling is paused. Publishing runs only on demand after an explicit batch instruction or a valid checkbox approval; no background run should invent authorization.
- Check prior progress and platform state before submitting. Never resubmit a successfully submitted/scheduled work. For partial success, continue only platforms not already submitted. Verify actual results and links, write back exceptions and available analytics, and sync every related task.
- Keep the Mac as a temporary execution endpoint and remove only task-created temporary media when safe. End-to-end publication remains unverified until the first explicitly authorized ready batch.
## 最新智能排期：用户指定当天全部发完（2026-12-11）
用户要求每次智能排期均在其设置的当天发布完毕，不自动跨日。沿用Notion配置「开始时间」字段作为目标发布日期（北京时间Asia/Shanghai），智能排期必须填写该日期；若包含具体时刻，从该时刻之后安排。Codex收到明确批次发布授权后，在目标日00:00至23:59内为全部获批视频及选定平台自主安排具体时刻和合理间隔，优先使用平台支持的定时发布。旧的每日一条试验或跨日分散排期不再适用。每日每平台上限及时间段留空则无需人为固定上限；用户明确填写的限制若与同日发完冲突，或平台审核、频率、权限、素材有效期等导致无法完成，报告实际未完成项，不擅自改日期或绕过限制。目标日期未填则仅缺此必要配置，向用户补充确认；已过去的日期不自动改为今天。提交/定时/审核中不等于实际发布，按平台回查并记录真实时刻。保持按编号授权、双向关联、72小时清理和其他最新规则。本次只更新长期规则，不设本批日期或启动发布。


## Execution-path and schedule guardrails (2026-12-11)

- Follow the latest project workflow: execute through the authorized Mac ChatGPT desktop app's built-in local browser and official creator dashboards. The installed `social-auto-upload` CLI uses an independent Chromium session; it is not the same authenticated browser, and production use is not assumed compatible.
- For intelligent scheduling, use the configured start date and place all items within that same China Standard Time calendar day. Do not roll the batch into another day or silently replace a missing/past date; ask for the missing date/configuration.
- A command authorizes only the current frozen batch version and configured, confirmed accounts/platforms. A successful, submitted, scheduled, or under-review work is already processed for deduplication purposes.
- One-time 24-hour and 72-hour analytics follow-ups may be scheduled after publication; no recurring approval polling is enabled.

## 最新发布环境偏好：Space云端优先（2026-12-11）
用户希望Codex在可行时直接通过ChatGPT Space/Library取得云端成品并在受支持的Codex云端执行环境完成发布，不经用户Mac、不要求电脑开机。Space是文件协作入口，不等于发布运行环境；先实际验证云端执行能力、私有成品读取及校验、平台正常授权与账号会话、上传和定时支持、结果回查与Notion写回。不假定云端已具备本地登录状态，不转移本地凭据或绕过平台/产品访问限制。验证成功的平台优先云端；不具备正常云端发布条件时保留现有已授权Mac本地方案作为备用，切换前核对实际后台状态及去重记录，避免双端重复提交。云端失败/受限如实记录，不虚报接通。若云端与本地均不可用，告知具体障碍。
现有Notion配置表和原生关联保持不变，以同一批次编号/版本、用户授权、逐平台发布状态为准。继续按需由Codex执行，用户指定当天全部发完，保留72小时云端媒体生命周期（Space引用不延长原文件到期时间；不创建无用副本），本地备用时只按需临时取件、用完即清。不新增收费服务或重复发布任务。当前仅变更优先级和授权评估方向，尚未验证云端发布链路，不启动任何批次。


## 最新智能排期：一次性提交全部定时发布任务（2026-12-11）
用户要求Codex在一次执行中为指定批次所有获批视频安排好具体发布时间，逐条上传、填写、设置封面/合集，使用平台支持的定时发布功能正式提交并回查，不是在各时间点重新启动Codex或由本机等待后逐条上传。继续沿用用户指定的北京时间日期，当天全部发完；按已确认平台、账号、版本及授权范围执行，核对既有定时和已发布记录，避免重复提交。平台确认完整媒体与定时任务已接收且无需本地文件后清理临时文件；只有实际确认定时成功且由平台托管的任务才不依赖Mac持续运行。定时不等于已发布；逐条写回计划时刻、实际提交/审核/发布状态、作品ID与异常。遇平台定时不支持、权限受限、时刻已过、额度不足或审核延迟，记录未完成项并告知用户，不擅自跨日、不绕过限制。当前Space云端发布测试暂缓，继续Mac本地Codex方案；不增加定时轮询。此规则变更不构成当前批次发布授权，不解除暂停，不将单条测试授权扩大为整批。


## 最新决定：取消自动上传开发（2026-12-11）
用户取消自行开发自动上传/发布系统，改由用户使用官方后台或自行选择现成多平台发布产品。停止Agent自动上传、自动定时提交、Space发布测试及相关开发、安装和调试；旧批次授权、触发命令不再作为自动发布执行授权。保留云端制作、审片、封面字幕文案、成品交付、Notion双向关联、历史记录、数据复盘及72小时媒体清理。现成第三方产品仅供用户自行评估，不代表已授权登录或发布。不擅自卸载既有工具、删除历史记录、清除账号凭据或撤销平台定时作品。若仍有本地发布进程或平台既有定时任务，应核实并按用户实际授权处理，不能假定规则更新已停止本地进程。此决定优先于所有旧自动发布规则。

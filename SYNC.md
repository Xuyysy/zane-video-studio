# 跨会话恢复与多项目隔离

项目 ID：zane-video-studio；所属仓库：Xuyysy/zane-video-studio。新聊天启动词：同步 AI 剪辑项目。

## 启动与路由
1. 明确 project_id，不能把其他项目的规则/文件/记忆套入本项目；在 Dot 的项目专用工作目录使用本仓库。逻辑隔离不代表权限沙箱。
2. 读取 main 最新 WORKFLOW.md（执行规则唯一来源）、SYNC.md、records/INDEX.json；按需加载 SKILLS.md 中原版 Skill。AGENTS.md 为通用 Agent 入口。仅恢复选定 task_id。
3. 核对 task_id、最近 checkpoint、真实 Actions run、可访问产物及权限；不要把过期附件、旧聊天推测当作真实产物。重新核验状态后继续首个未完成步骤，已验证且输入与版本未变的阶段不重复执行。
4. 未找到任务、存在冲突或缺失时标 blocked，先核对来源，不能捏造状态。

## 持久化契约
- 任务编号 VID-YYYYMMDD-NNN，每天从已存在编号的下一号分配，不复用；同时分配时重新核对提交，避免冲突。
- records/INDEX.json 仅放可公开的任务 ID、状态、checkpoint 路径及下一步；任务文件 records/<task_id>/checkpoint.json 从 task-evidence.example.json 起步，含项目 ID、版本、执行环境、实际选用工具证据、输入输出、审批、失败原因、下次动作。
- 每个关键阶段开始、完成、失败、等待审核、规则变更、会话交接立即提交真实 checkpoint，并更新索引；保留 Git 历史。OpenMontage 原版 checkpoint 文件使用其原版位置和结构，公开可保存的部分随任务记录索引。
- 生产 Actions 暂用 requests/current.json 单槽触发。提交任务前先检查 Actions 是否还有在运行的生产任务；不覆盖其他任务的请求，等待结束再提交。按任务编号独立保存获授权的请求与结果索引，不在公开仓库保存原始长视频或私人内容。
- 状态：pending / in_progress / waiting_approval / blocked / completed；完成须有真实选用工具、最终 MP4 与 QA 可核验证据；不强制六项目。
- 文件与运行日志：记录真实位置、哈希（可用时）、过期时间、重建条件；Actions 附件通常按配置保留三天，不是永久存储。对于有权保存的成品，确认用户允许后另存合适云端位置；无法访问则标缺失，不自动宣称可恢复。
- GitHub 为公开规则及可公开执行记录的权威来源；用户私有 Notion 视频剪辑同步页为导航、摘要和非公开上下文的入口。每阶段完成由当前 Agent 同步两处；若一边失败记录待同步。为保护隐私不在公开库写入私有 Notion URL、敏感上下文或未经授权的内容。
- 不自动运行新的同步服务；新会话必须通过入口主动读取。ChatGPT 项目指令及 Dot 项目路由由用户在产品界面配置，不能假设已配置。

## 借鉴的上游原版机制
- OpenClaw: https://docs.openclaw.ai/concepts/multi-agent — 独立 workspace / session scope。
- LangGraph: https://langchain-ai.github.io/langgraph/concepts/persistence/ — thread_id 与 checkpoint。
- OpenMontage: https://github.com/OpenMontageInc/OpenMontage/blob/main/skills/meta/checkpoint-protocol.md — 原版阶段恢复与审批。
仅借鉴机制，不部署额外 Agent 框架；OpenMontage 使用原版 checkpoint。

## 创意交接恢复
每次恢复指定视频同时读取私有 Notion 任务正文的最新已确认创意简报和版本，核对源 ID 与 GitHub checkpoint。缺少确认时仅允许素材分析及讨论，不正式渲染；已确认或明确授权执行后 Dot 全权自主创作、选工具和制作；仅必要边界变化需重新确认。用户无需维护文档。

## 最新自主导演规则
以 WORKFLOW.md 最新用户授权为准，原有六工具链仅供复用。新会话无需沿用旧工具路径；记录实际选用工具、版本及结果，未使用工具不算缺项。研究案例、创意决策及 QA 保存任务正文，用户无需维护。

## 发布批次恢复
发布恢复先读取最新 WORKFLOW.md 和私有 Notion 批次审批、固定版本及逐平台真实状态。首条完整成片与双平台文案获批的明确批次才有发布权限；历史已发布状态不授权重发。仅视频号/小红书已确认账号，核对批次ID/版本与去重记录后继续未完成平台，不重复已提交的任务。权限、账号、审核中/定时/实际发布均如实记录；发布凭据和私人发布信息不得入公开仓库。

## 本地发布接续
最新授权使用用户Mac负责两平台发布，剪辑仍云端。恢复时验证Dot真实电脑连接、在线状态、私有成品可访问性及获批批次；本地离线则保留待处理，不重复上传或宣称已执行。账号/审批/逐平台回查遵循最新WORKFLOW。

## 本地临时文件恢复
云端为唯一长期归档，Mac逐条临时下载。恢复先查实际平台状态、云端成片及本任务临时文件清单；无活动上传时安全清理仅本任务文件，重试从云端取回，不清除正常登录或用户其他文件。清理证据和数据仅写私有Notion。

## 72小时生命周期恢复
检查私有Notion逐文件登记及真实到期状态；专属云端媒体目录的项目生成文件72小时到期，过期标记失效，按授权实际清理；用户原件、其他项目及长期轻量数据不清理。Mac仍用完即清。记录实际调度与清理结果。

## 双平台统一发布恢复
统一恢复 Mac 上 ChatGPT 桌面应用内置本地浏览器的 Work 任务连接及一套审批队列、临时文件和数据流程；核验两个后台各自真实会话/结果及已有合集权限。用户自行创建合集，Dot只匹配已有。单平台成功不重复提交；当前实际访问障碍留在私有Notion。

## 最新按编号发布恢复
通过私有Notion同步页定位双向关联的任务总表与发布配置表；按独立批次编号精确查询、核对版本及交付清单。用户本人明确说「发布 批次编号」或本人勾选审批均可授权，择一即可。Codex按需执行，回写配置表及实际交付任务；Dot不再发布、不重复建行。见WORKFLOW最新节。

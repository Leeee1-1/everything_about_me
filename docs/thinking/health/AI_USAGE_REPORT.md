# AI 使用报告

> 主体叙事：AI 从现实工程量评估的角度约束我「既要又要」的想法；我从人机边界的角度恪守协作定义，约束 agent 不越权代理。互相约束、分工明确，才达成协作。

## 1. 我「既要又要」的起点

> 待本人填写：BRIEF 列了三目录、三篇综述、三张图、小游戏、两套交付物。我当时为什么觉得都能做完。

## 2. 第一道约束：AI 用工程量把我拉回来

> 待本人填写：全量转写的时间预算 + 转译丢失信息。我被说服的那一刻——是哪句话或哪个数字让我放弃全量。

事实底稿见 `interaction_with_agent/`。

## 3. 第二道约束：我用边界把 AI 拉回来

> 待本人填写：AI 要做最小闭环 + 代劳手写；我提醒只需做好基础工作。凭什么判定「代劳手写」是越界（引 README 里对协作的定义）。

详见「被否决的方案」一节（原稿不单独交付，内容并入本报告）。

## 4. 互相约束之后的分工

> 待本人填写：哪些必须我写、哪些 AI 可以补、边界画在哪。

## 5. 结论

> 待本人填写：协作和雇佣到底差在哪——用我自己的话说。

---

## 附：事实层（AI 整理，可直接引用）

### 用了什么

| 类别 | 具体 | 用在哪 |
|---|---|---|
| 主力工具 | Claude Code（VS Code 扩展） | 全部轮次的访谈、建目录、装 MkDocs、写文件 |
| 模型 | deepseek-v4-flash[1m] | 全部轮次；长上下文用于读 BRIEF 与整份日志 |
| 自建 skill | socratic-interlocutor（已上传 GitHub） | Round 1 重档访谈，每轮两问 |
| 他人 skill | thinking-first-principles / pre-mortem / reversibility / steel-manning / theory-of-constraints | 前期构思阶段 |
| 领域 skill | body-optimizer | Round 13，算 BMR/TDEE 与方案 |
| 联网 | WebSearch × 4 | Round 13，核对体脂估计、蛋白质、减重速率、膳食指南 |
| 基础工具 | Bash / Read / Write / Edit | 目录探查、环境安装、mkdocs build、文件写入 |
| 异源审查 | WorkBuddy（不同模型） | 12.05 技术搭建，只读判断不代笔 |

说明：除 WorkBuddy 外，其余工具跑同一模型家族，因此没有让它们互相评审。

### 五阶段时间线

| 轮次 | 日期 | 在解决什么 | 调用的工具 |
|---|---|---|---|
| Round 1 | 12.02 16:40 | 课程按什么给分；网站呈现结果还是过程 | socratic-interlocutor 重档、Bash、Read |
| Round 8 | 12.02 | 确认三文件夹构思；建目录；装 MkDocs；补 README | Write、Bash、Edit |
| Round 12 | 12.02 | 站点形态收敛为单一 blog；评估减脂交付候选 | Edit |
| Round 13 | 12.03 | 减脂主攻；算 BMR/TDEE；公开资料核对 | body-optimizer、Bash、WebSearch ×4、Read |
| Round 14 | 12.03 | 合写 agent 资料补充 principles.md | Write、Edit(mkdocs nav)、Bash(mkdocs build) |

第 2–7 轮、第 9–11 轮按当时的要求未记录。

### 文件产出账

| 文件 | 谁写的 |
|---|---|
| `BRIEF.md` | 人 |
| `README.md` | 人（AI 补了「怎么读这个项目」一小节） |
| `docs/thinking/health/principles.md` | AI，公开资料整理，附来源 |
| `docs/thinking/health/关于运动健康.md` | 人，写到一半 |
| `interaction_with_agent/phase-00-bootstrap.md` | 人原话 + AI 回复（部分缺失） |
| `mkdocs.yml` / 站点骨架 | AI（技术内容） |

### 记录缺口

- Round 2–7、9–11：未记录
- Round 12、13、14：Agent 回复为「（下一轮补录）」，「我的判断」四栏全空

这些缺口存在，如何处理由本人决定。

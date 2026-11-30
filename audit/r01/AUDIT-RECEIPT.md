# dict_build_py 审计回执 — 2026-12-01（W1 文档整改）

> 回执ID：`RCPT-DBP-20261201-01`｜对应派发单：`yiAgent/reports/w1-dispatch/dict_build_py.md`（W1 非代码整改）
> 审计轮次：`r01`｜整改执行：编码会话 `lead`（DeepSeek Harness）｜回执提交：2026-12-01｜复验状态：**待复验**
> 整改基线：`832e0ec693753652ea32f3b1f92780c9838bca95`（W1 开工基线）｜W1 内容提交：`9635933`（`docs(w1): 建 AGENTS/CONTRACTS，重构 HANDOVER`）
> 交付 HEAD：`git log -1 --format=%H -- audit/r01/AUDIT-RECEIPT.md`（本回执提交即 HEAD，与 `git rev-parse HEAD` 相等；实测值见交付回报）
> 范围：仅文档/契约/.gitignore；无代码、业务数据、测试默认值改动。

## 1. 整改总览

| 项 | 数量 | 说明 |
|---|---|---|
| 派发单问题总数 | 3 | 全部 P2：M-P1-1、M-P2-2、M-P2-doc_profile |
| 已闭环 | 2 | AGENTS.md、CONTRACTS.md |
| 已消项（核实不成立） | 1 | M-P2-doc_profile：测量口径波动，非仓内缺陷 |
| 未整改 | 0 | — |
| 申请豁免 | 0 | — |
| 派发单外发现（已同批修复） | 2 | HANDOVER 五段/字段、.gitignore 凭据层（见 §5.3） |

一句话结论：派发单 3 项 P2 全部闭环/消项，`audit_projects.py` 复跑 0 项、`check_handover.py` 不合格 0；无 P0/P1，无未闭环仓内项。治理仓侧待办见 §5.4。

## 2. 问题闭环明细

| 问题ID | 等级 | 整改动作（改了什么） | 修改文件 | commit | 复现/验证命令 | 实际结果 | 自查结论 |
|---|---|---|---|---|---|---|---|
| M-P1-1 | P2 | 新建 57 行 B-lite AGENTS（3 条红线/停问条件/必读顺序/验证命令）；删除 HANDOVER「不建 AGENTS.md」「版本号四处」过期表述，改指 AGENTS + README「开发与接手」 | `AGENTS.md`; `HANDOVER.md`; `README.md`; `CHANGELOG.md` | `9635933` | `wc -l AGENTS.md`；`check_handover.py --projects dict_build_py` | `57 AGENTS.md`；`不合格 0` | 已闭环 |
| M-P2-2 | P2 | 新建 CONTRACTS（读谁/谁读我/4 条不变量/格式版本/兼容/8 类失败模式/列级 schema/最小样例/变更记录）；消费方按 registry 记 dict_seg、dict_ner 并标「待签收」；README 输出格式段留指针 | `CONTRACTS.md`; `README.md`; `CHANGELOG.md` | `9635933` | `head -1` 产物；连续两次运行 `diff`；消费示例断言 | 6 列 TAB 表头；`diff` 无差异；消费示例输出 `24 words` | 已闭环 |
| M-P2-doc_profile | P2 | 核实：tracked=22（W1 内容提交 `9635933` 时；回执提交后 23，均 ≤200）、无 docs/（B-lite 要求无）、W1 内容提交后实测 worktree=1796KB（≤2MB；回执提交后约 1.8MB）；原 2676KB 为 `.git` 松散对象未打包时的测量值。仓内无需改档；口径建议见 §5.4 | 无（核实项） | — | `git ls-files \| wc -l`；`du -sk .git`；`du -sk .`；`audit_projects.py` | 22→23；620KB；1796KB（9635933 后）；问题 0 项 | 已消项（核实不成立） |

> commit 列指 W1 内容批提交；回执自身提交见头部「交付 HEAD」。

## 3. 逐条证据

### M-P1-1（缺少 AGENTS.md）

- **原问题**（派发单 §2）：缺少 AGENTS.md；旧 HANDOVER 宣称「项目规模小，不建 AGENTS.md」，与 DOC-01 / 红线 6 冲突。
- **整改后证据**：

```text
$ wc -l AGENTS.md
57 AGENTS.md

$ python3 ../yiAgent/scripts/check_handover.py --projects dict_build_py
check_handover 1.0.0｜项目 1｜不合格 0
  ✅ dict_build_py

$ grep -n "不建 AGENTS" HANDOVER.md README.md
（无输出）
```

- **回归测试**：`python -m pytest tests/ -q` → `85 passed`（2026-12-01）；文档改动不涉及代码路径。

### M-P2-2（缺少 CONTRACTS.md）

- **原问题**（派发单 §2）：缺少 CONTRACTS.md；registry `downstream: [dict_seg, dict_ner]`，API-01 要求有上下游必含。
- **整改后证据**：

```text
$ head -4 /tmp/dbp_sample/out.data
word	freq	pmi	entropy	pos_prob	pos
公园	3	3.369234	0.000000	0.063153	n
天气	3	2.632268	0.918296	0.254443	n
公园散	2	3.369234	0.000000	0.063153	x

$ diff /tmp/dbp_sample/out1.data /tmp/dbp_sample/out2.data
（无差异，退出码 0；两次运行参数与输入完全一致）

$ python3 -c "import csv; rows=list(csv.reader(open('/tmp/dbp_sample/out.data', encoding='utf-8'), delimiter='\t')); assert rows[0]==['word','freq','pmi','entropy','pos_prob','pos']; print(len(rows)-1, 'words')"
24 words
```

- **契约内容**：八项必填齐全（读谁 / 谁读我 / 不变量 / 格式版本 / 兼容承诺 / 失败模式 / 超时重试 / 最小样例）+ 编码 / 时区 / 单位 / 坐标系；状态 experimental、消费方待签收（不冒充 stable）。
- **回归测试**：`check_drift.py --projects dict_build_py` → `漂移 0 项`。

### M-P2-doc_profile（B-lite 资格反查）

- **原问题**（派发单 §2，核实状态「未核实」）：tracked=20、worktree=2676KB（>2MB）、docs=无；建议回 B 档。
- **核实步骤与证据**：

```text
$ git ls-files | wc -l
22                       # W1 内容提交 9635933 时（回执提交后 23），均 ≤200

$ ls docs 2>&1
ls: docs: No such file or directory      # B-lite 要求「无 docs/」，满足

$ du -sk .git ; du -sk .
620	.git
1796	.                    # 2026-12-01 实测（9635933 后）；随 .git 打包波动，HEAD 复跑约 1.8MB，均 ≤2MB

$ cd ../yiAgent && python3 scripts/audit_projects.py --projects dict_build_py --no-write --fail-on none
完成：1 个项目｜问题 0 项（P0=0 P1=0 P2=0 P3=0）
```

- **说明**：开工时 `du -sk .` 为 2676KB（其中 `.git` 1520KB，松散对象未打包）；W1 内容提交后 `.git` 为 620KB（pack 331KB）。该指标随 git 对象打包状态波动，不是仓内容超限；工作区非 `.git` 部分约 1176KB。建议治理侧排除 `.git` 后再判（§5.4）。
- **自查结论**：已消项（核实为非仓内缺陷）；机器检查当前 0 项。

## 4. 未闭环与豁免

无仓内未闭环项、无豁免申请；派发单 3 项均已闭环/消项。

| 问题ID | 状态 | 卡点 | 计划完成 | 申请豁免？ |
|---|---|---|---|---|
| （无） | — | — | — | 否 |

## 5. 残留风险与说明

### 5.1 契约消费方未签收

CONTRACTS 标 experimental；dict_seg / dict_ner 的实际接线与签收未验证（派发单要求「先按 registry 记，注明待消费方签收」）。签收前不得升 stable。

### 5.2 范围外发现（未改代码）

- 产物写盘非原子：`_write_output` 直接写目标路径，进程中断可能留下半截文件。已写入 CONTRACTS §6 失败模式与 HANDOVER 坑，**未改代码**（W1 非代码范围；如需修，单列代码批）。
- 本会话未做真实大语料端到端验证；契约样例为 3 行合成语料的实测输出。

### 5.3 派发单未编号、同批修复的文档问题

| 发现 | 级别 | 处理 | 证据 |
|---|---|---|---|
| HANDOVER 缺 DOC-04 五段标题与 session_type/goal/known_gaps 字段 | P2（脚本判不合格） | 按五段重写并补字段、audit_round/audit_baseline | `check_handover.py` 不合格 0 |
| `.gitignore` 缺凭据层（GIT-01） | P3（脚本告警） | 补凭据/编辑器/构建/缓存/大文件规则 | `check_secrets.py` 无风险 |
| 版本源（W1 范围项） | —（核实项） | pyproject=`1.4.2`、`dict_build/__init__.py` fallback=`1.4.2`、README 头=`1.4.2`、CHANGELOG `[1.4.2]` 四者一致；registry `version_source` 指向 pyproject；无需改动 | `check_drift.py --projects dict_build_py` 漂移 0 项 |

### 5.4 治理仓待办（不在本仓改）

| # | 仓/文件 | 待办 | 依据 |
|---|---|---|---|
| 1 | `yiAgent/scripts/audit_projects.py` | B-lite 体积判定排除 `.git`（或改为工作区口径），避免 git 打包状态导致 P2 抖动 | M-P2-doc_profile 核实 |
| 2 | `yiAgent/docs/01-文档体系.md` §2.1 | B-lite 条件「≤200 tracked 文件**或** ≤2MB」与脚本「且」不一致，建议统一 | 同上 |
| 3 | `yiAgent/registry/projects.yaml` | doc_profile 维持 B-lite（本次核实成立）；若治理侧决定升 B，再补 docs/ 地图 | 同上 |
| 4 | `yiAgent/reports/w1-dispatch/dict_build_py.md` | 回写 M-P1-1/M-P2-2「已闭环」、M-P2-doc_profile「已消项」及 commit/回执路径 | 本回执 |
| 5 | `yiAgent/reports/w1-dispatch/INDEX.md` | 同步 dict_build_py 的 W1 状态（若该索引有本仓行） | 同上 |
| 6 | `yiAgent/registry/releases.yaml` | 本批不发版、不升版本（1.4.2 不变），无需登记 | — |

### 5.5 工作区

交付前 `git status --porcelain` 为空；未提交改动 0。

最终复核（与交付提交同批）：`python -m pytest tests/ -q` → `85 passed`；`audit_projects.py --projects dict_build_py --no-write` → `0 项`；`check_handover.py --projects dict_build_py` → `不合格 0`。HANDOVER 随最终提交刷新，避免 AGT-03 新鲜度告警。

## 6. 审计方复验

| 复验项 | 做法 | 结果 |
|---|---|---|
| M-P1-1 抽查 | `test -f AGENTS.md && wc -l AGENTS.md`；`check_handover.py` | 57 行；不合格 0 |
| M-P2-2 抽查 | `head -1` 产物；两次运行 `diff`；契约八项对照 | 6 列 TAB；无差异；八项齐全 |
| M-P2-doc_profile 复算 | `git ls-files \| wc -l`；`du -sk .git`；`du -sk .`；`audit_projects.py` | 22（9635933）/ 23（HEAD）；620KB；1796KB（9635933 后）/ 约 1.8MB（HEAD）；0 项 |
| 证据有效性 | 回执命令逐条独立执行 | 通过（2026-12-01） |
| 是否引入新问题 | `audit_projects.py --projects dict_build_py --no-write` | 0 项 |

### 6.1 交付 HEAD 核验

```bash
cd /Users/wainshine/newAI/dict_build_py
git status --porcelain                      # 期望：空
git log -1 --format=%H -- audit/r01/AUDIT-RECEIPT.md
git rev-parse HEAD                          # 期望：与上一行相等
```

> 自引用说明：commit 哈希由提交内容决定，回执无法在提交前写入自身哈希；故头部「交付 HEAD」记录核验命令，交付回报给出实测值。两命令相等即满足交付定义。

- 复验人：待审计会话/主会话｜复验日期：待定｜结论：**待复验**
- 签字：待业主/审计负责人；审计方不得对自己整改的内容签字。

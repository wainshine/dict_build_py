# dict_build_py 审计回执 — 2026-12-13

> 回执ID：`RCPT-DBP-20261213-03`｜对应报告ID：`none`（业务仓自服务自审 L1，无治理侧 AUD 报告；自审不替代 L2）
> 审计轮次：`review-1213`｜整改执行：`lead`（DSH 主会话，自审→自修→自验，未启用子智能体）｜回执提交：`2026-12-13`｜复验状态：`待复验`
> 整改基线：`audit-baseline: 03bfe13`（review-1213 自审对象 commit；上一轮回执 [audit/r02/AUDIT-RECEIPT.md](../r02/AUDIT-RECEIPT.md)）｜整改提交：`bdabb54`（本回执随收口提交落盘，HEAD 以 `git log -1` 为准）
> 自检：`python3 ../yiAgent/scripts/project_selfcheck.py --project dict_build_py --json` → `result=PASS`，5/5 门禁 exit 0（自检 head=`bdabb54`，dirty=false，2026-12-13 21:17）
> 关联：[AGENTS](../../AGENTS.md)、[HANDOVER](../../HANDOVER.md)、[CONTRACTS](../../CONTRACTS.md)、[CHANGELOG](../../CHANGELOG.md)、[上一轮回执](../r02/AUDIT-RECEIPT.md)

## 1. 整改总览

| 项 | 数量 | 说明 |
|---|---|---|
| 报告问题总数 | 8 | 本轮 L1 自审发现 A-01~A-08（无治理侧报告，编号由本轮自审定义，不复用 r01/r02 编号） |
| 已闭环 | 7 | A-01~A-07，逐条见第 2/3 节 |
| 部分完成 | 0 | — |
| 未整改 | 1 | A-08：registry 的 `last_commit`/`health` 未随本轮刷新；治理仓只读，不在本仓权限内 |
| 申请豁免 | 0 | — |

一句话结论：本轮自审无 P0/P1；A-01（P2，验证命令不可复现）与 A-02~A-07（P3，文档/回执符合性）已闭环并有复跑证据；A-08（P3）属治理仓范围外未整改。自审结论不替代 L2 独立审计，复验状态待治理侧更新为已通过。

## 2. 问题闭环明细

> 问题ID 为本轮自审编号（无治理侧报告，未沿用历史 r01/r02 编号）；A-01~A-07 的 commit 列为本轮整改提交 `bdabb54`。

| 问题ID | 等级 | 整改动作（改了什么） | 修改文件 | commit | 复现/验证命令 | 实际结果 | 自检结论 |
|---|---|---|---|---|---|---|---|
| A-01 | P2 | HANDOVER/AGENTS/README/CONTRACTS 的验证命令由 `python` 改为 `python3`（Windows 注明 python），并刷新 HANDOVER 验证时间与结果；不再复现 exit 127 | `HANDOVER.md`; `AGENTS.md`; `README.md`; `CONTRACTS.md` | `bdabb54` | `python3 -m pytest tests/ -q`；`bash scripts/check.sh` | 85 passed（2.92s）；check.sh exit 0；旧命令 `python -m` 实测 exit 127 | 已闭环 |
| A-02 | P3 | HANDOVER 按模板补 `session-id`/`下一步执行者`/`关联`/`版本域`/`未提交改动明细`/`已知失败`，`audit-round` 由 r02 改为 review-1213、`audit-baseline` 改为本轮对象 `03bfe13`，刷新 HEAD/最近验证/待办/下一步 | `HANDOVER.md` | `bdabb54` | `grep -nE "session-id\|writer/until\|audit-round\|audit-baseline\|版本域\|未提交" HANDOVER.md`；`check_handover.py` | 字段命中第 8~11、20、26 行；不合格 0 | 已闭环 |
| A-03 | P3 | AGENTS 按模板补角色与责任边界（§2）、自主推进与 5 类停问（§4）、硬纪律（§3）、交付自检（§6），删除硬编码测试数，仍保持 ≤60 行 | `AGENTS.md` | `bdabb54` | `wc -l AGENTS.md`；`grep -n "^## " AGENTS.md` | 60 行；§2/§4/§6 均存在 | 已闭环 |
| A-04 | P3 | README 补 DOC-03 段 7「测试与验证（开发与接手）」与段 8「已知限制」，登记 review-1213 回执，测试数改为以 pytest 收集为准 | `README.md` | `bdabb54` | `grep -nE "^## (测试与验证\|已知限制)" README.md`；`check_links.py` | 第 265、290 行命中；未发现断链 | 已闭环 |
| A-05 | P3 | CHANGELOG 删除「AGENTS 57 行」失实数字（实际 58），新增 review-1213 自审整改条目；与 CODE 事实一致 | `CHANGELOG.md` | `bdabb54` | `grep -n "review-1213\|≤60 行" CHANGELOG.md`；`check_claims.py --root .` | 第 9、11 行命中；错误 0 警告 0 | 已闭环 |
| A-06 | P3 | CONTRACTS 最小样例生成命令改 `python3`，标注 2026-12-13 复跑一致，变更记录追加复核行（不改字段/语义） | `CONTRACTS.md` | `bdabb54` | `python3 -m dict_build /tmp/dbp_sample/corpus.txt ...` + `diff` 样例 | 前 4 行与 CONTRACTS §8 逐字节一致（exit 0） | 已闭环 |
| A-07 | P3 | 新建本轮统一回执路径并落盘（本文件），README/HANDOVER 登记指针 | `audit/review-1213/AUDIT-RECEIPT.md`; `README.md`; `HANDOVER.md` | 本回执随收口提交 | `test -f audit/review-1213/AUDIT-RECEIPT.md && wc -l audit/review-1213/AUDIT-RECEIPT.md`；`check_links.py` | 文件存在；链接检查通过 | 已闭环 |
| A-08 | P3 | 未整改：registry 中本仓 `last_commit: 2026-12-01`、`health: warn` 未随本轮刷新；治理仓只读，本仓不改 registry | — | — | `grep -n -A16 "name: dict_build_py" ../yiAgent/registry/projects.yaml` | `last_commit: "2026-12-01"`、`health: warn` 仍为旧值 | 未整改（治理仓范围外，见 §4） |

## 3. 逐条证据

### A-01（HANDOVER/AGENTS 验证命令不可复现，`python` 不存在）

- **原问题与证据**（整改前 `03bfe13`）：`python -m pytest tests/ -q` 实跑 `bash: python: command not found`，退出码 **127**；HANDOVER 状态快照仍写「2026-12-01 最近验证」且 HEAD 无短哈希。对照回执模板「复现命令必须能独立运行」。
- **整改后证据**：

```text
命令：command -v python; echo exit=$?
输出：（空）；exit=1
命令：python -m pytest tests/ -q; echo exit=$?
输出：bash: python: command not found；exit=127
命令：python3 -m pytest tests/ -q
输出：85 passed, 1 warning in 3.34s
命令：bash scripts/check.sh
输出：==> OK: 本地门禁通过（85 passed，2.92s）；exit=0
时间：2026-12-13 21:17
```

- **回归测试**：`bash scripts/check.sh` exit 0；`python3 -m dict_build --help` exit 0。
- **关联变更**：CHANGELOG「review-1213」条目；CONTRACTS 生成命令同步；HANDOVER §3.2 坑表新增「python 不存在」行。

### A-02（HANDOVER 模板字段与轮次未按要求维护，AUD-14/DOC-04）

- **原问题与证据**（整改前）：`audit_round：r02`、`audit_baseline：67a4f00`（W2 开工基线，非本轮对象），全文无 `session-id`、`下一步执行者`、`关联` 行，缺「版本域」「未提交改动明细」「已知失败/报错」；`templates/HANDOVER.template.md` 要求这些字段。
- **整改后证据**：

```text
命令：grep -nE "session-id|writer/until|audit-round|audit-baseline|版本域|未提交" HANDOVER.md
输出：8:> session-id：`review-1213/dict_build_py/lead`｜goal：…｜下一步执行者：主会话（回执复验/代签由治理侧或审计会话执行）
      9:> writer/until：`lead` / `2026-12-13 23:00`｜known_gaps：…
      10:> audit-round：`review-1213`｜audit-baseline：`03bfe13`（本轮自审对象 commit；上一轮回执 audit/r02/AUDIT-RECEIPT.md）
      11:> 关联：[README](./README.md)、[AGENTS](./AGENTS.md)、[CONTRACTS](./CONTRACTS.md)、[CHANGELOG](./CHANGELOG.md)、[本轮回执](…)
      20:| 版本域 | 产品版本（`1.4.2`；发版由业主签字） |
      26:**未提交改动明细**：（已按实际改为「无」）
时间：2026-12-13 21:18
```

- **回归测试**：`python3 ../yiAgent/scripts/check_handover.py --projects dict_build_py` → 不合格 0，`✅ dict_build_py`。
- **关联变更**：CHANGELOG「review-1213」条目；无契约变化。

### A-03（AGENTS 与当前模板关键段脱节）

- **原问题与证据**（整改前）：`wc -l AGENTS.md` = 58；仅含位置/必读/三条红线/Git 纪律/验证命令/停问/交付自检，缺模板要求的**角色与责任边界**、**自主推进规则**、**禁止事项**；§4 硬编码「85 passed」（模板硬规则 8：不写会过期的数字）。
- **整改后证据**：

```text
命令：wc -l AGENTS.md; grep -n "^## " AGENTS.md
输出：60 AGENTS.md
      6:## 0. 你所在的位置
      12:## 1. 必读顺序（不得跳读）
      20:## 2. 角色与责任边界
      29:## 3. 硬纪律（违反即停手并上报）
      36:## 4. 自主推进（除 5 类停问外连续做到里程碑）
      44:## 5. 验证命令（交付前必跑）
      54:## 6. 交付自检
时间：2026-12-13 21:18
```

- **回归测试**：仍满足 B-lite「AGENTS ≤60 行」；`check_links.py` 对 AGENTS 内链接未报错。
- **关联变更**：CHANGELOG 删除「57 行」表述；无契约变化。

### A-04（README 段 7/段 8 缺位、回执未登记）

- **原问题与证据**（整改前）：README 二级标题无「测试与验证」「已知限制」；测试命令藏在「开发与接手」且用 `python -m pytest`（本机 exit 127）；项目结构与「文档」表未登记 review-1213 回执，测试数硬编码「85 个」。
- **整改后证据**：

```text
命令：grep -nE "^## (测试与验证|已知限制)" README.md
输出：265:## 测试与验证（开发与接手）
      290:## 已知限制
命令：python3 ../yiAgent/scripts/check_links.py --root .
输出：✅ 未发现断链
时间：2026-12-13 21:18
```

- **回归测试**：`check_links.py` 无断链；README 文档表新增回执行、项目结构新增 `audit/review-1213/`。
- **关联变更**：CHANGELOG「review-1213」条目；无契约变化。

### A-05（CHANGELOG 宣称与产物不一致）

- **原问题与证据**（整改前）：`[Unreleased]` 写「新增 AGENTS.md（57 行，B-lite 版…）」，而 `wc -l AGENTS.md` 实际为 58 行——文档宣称与产物不一致（GOV-L0-6 同类缺陷）；且未登记本轮 review-1213 整改。
- **整改后证据**：

```text
命令：grep -n "review-1213\|≤60 行" CHANGELOG.md
输出：9:- review-1213 存量项目自审整改（2026-12-13）：HANDOVER 补 session-id/…；AGENTS 按模板补角色/自主推进/硬纪律（60 行内）…
      11:- 文档体系（W1，M-P1-1 / M-P2-2）：新增 `AGENTS.md`（B-lite 版，≤60 行：角色/红线/自主推进/停问条件/验证命令）…
命令：python3 ../yiAgent/scripts/check_claims.py --root .
输出：错误 0｜警告 0
时间：2026-12-13 21:18
```

- **回归测试**：`check_claims.py` 通过；`[Unreleased]` 不再出现会过期的行数。
- **关联变更**：无契约变化。

### A-06（CONTRACTS 最小样例命令不可复现、无近期复跑记录）

- **原问题与证据**（整改前）：CONTRACTS §8 生成命令用 `python -m dict_build`（本机 exit 127），输出标注仅「实测 2026-12-01」；模板要求「样例必须与实际产物一致；样例过期即契约缺陷」。
- **整改后证据**：

```text
命令：python3 -m dict_build /tmp/dbp_sample/corpus.txt -o /tmp/dbp_sample/out.data \
        --max-len 3 --min-freq 1 --pmi-threshold -10 --entropy-threshold 0 \
        --pos-threshold 0 --workers 1 --mem 64; echo exit=$?
输出：exit=0
命令：diff <(head -4 /tmp/dbp_sample/out.data) <(CONTRACTS §8 样例)
输出：（无差异）
时间：2026-12-13 21:16
```

- **回归测试**：产物前 4 行（表头 + 公园/天气/公园散）与契约样例逐字节一致。
- **关联变更**：CONTRACTS §9 追加 2026-12-13 复核行（类型：兼容，不改字段/语义）→ CHANGELOG 已记。

### A-07（review-1213 回执缺失）

- **原问题与证据**：`audit/` 下只有 `r01`、`r02`，无本轮统一目录 `audit/review-1213/AUDIT-RECEIPT.md`（docs/14 §14.3.1 要求本轮存量治理统一落点）。
- **整改后证据**：

```text
命令：test -f audit/review-1213/AUDIT-RECEIPT.md && wc -l audit/review-1213/AUDIT-RECEIPT.md
输出：文件存在（本文件）；220 audit/review-1213/AUDIT-RECEIPT.md
时间：2026-12-13 21:18
```

- **回归测试**：README「文档」表与 HANDOVER 关联/最近完成均已指向本回执；`check_links.py` 通过。
- **关联变更**：无契约变化。

### A-08（registry 字段未随本轮刷新，范围外）

- **原问题与证据**（来自治理仓只读文件）：

```text
命令：grep -n -A16 "name: dict_build_py" ../yiAgent/registry/projects.yaml
输出：last_commit: "2026-12-01"
      docs_grade: B-lite
      health: warn
时间：2026-12-13 21:14
```

- **整改后证据**：未改（治理仓只读，本仓无写权限；按任务边界不得改 registry）。
- **回归测试**：不适用。
- **关联变更**：计划由治理会话/业主在回执复验后更新 `last_commit` 与 `health`（见 §4）。

## 4. 未闭环与豁免

| 问题ID | 状态 | 卡点 | 计划完成 | 申请豁免？ |
|---|---|---|---|---|
| A-08 | 未整改 | registry 由治理仓维护（任务边界：只读），本仓不能改 | 回执复验后由治理会话/业主更新 | 否（不申请豁免，作为范围外事项转治理侧） |

> 本轮无 P0/P1；A-01~A-07 无未闭环项。自审结论不替代 L2，复验状态仍为「待复验」。

## 5. 残留风险与说明

- **未提交改动**：无。整改提交 `bdabb54` 后 `git status --porcelain` 为空；本回执随收口提交落盘（该提交哈希以 `git log -1` 为准，不在本文件内自引用）。
- **环境差异**：本机 Python 3.14.2 仅有 `python3`（无 `python`），CI 矩阵为 3.10/3.12/3.13；文档命令已按本机可复现口径统一。
- **范围外发现**：registry `last_commit`/`health` 未刷新（A-08，治理仓只读）；r02/W2 的 TST-14 代签仍挂在治理侧；契约消费方 dict_seg/dict_ner 未签收（CONTRACTS experimental）；B-lite 体积口径等治理侧待办见 HANDOVER §2。
- **未启用子智能体**：本轮为单会话自审→自修→自验，未派生 subagent。
- **审计隔离**：本会话不给自己审计的对象签字，不替代 L2；L2 由治理侧独立执行。

## 6. 验收记录

**自检输出摘要**（`project_selfcheck --project dict_build_py --json`，自检 head `bdabb54`，dirty=false，2026-12-13 21:17）：

```text
result=PASS
audit_projects   exit=0  issues=0 P0=0 P1=0 P2=0
check_handover   exit=0  ✅ dict_build_py
check_drift      exit=0  ✅ 未发现文档漂移
check_secrets    exit=0  0 项风险
check_test_gate  exit=0  ✅ dict_build_py: bash scripts/check.sh（探测；另跑 --run exit 0）
```

| 复验项 | 做法 | 结果 |
|---|---|---|
| 抽查 A-01 修改 | 重新执行 `bash scripts/check.sh` | 通过（exit 0，85 passed，2.92s） |
| 抽查 A-02/A-03 | `check_handover.py --projects dict_build_py`；`wc -l AGENTS.md` | 通过（不合格 0；AGENTS 60 行） |
| 抽查 A-04 | `check_links.py --root .` | 通过（未发现断链） |
| 抽查 A-05/A-06 | `check_claims.py --root .`；CONTRACTS 样例复跑 + diff | 通过（0 错误；样例逐字节一致） |
| 复现证据有效性 | 命令均可独立运行（`python3`），输出与本回执一致 | 通过 |
| 是否引入新问题 | `audit_projects.py --projects dict_build_py --no-write` | 无新增（问题 0 项，P0=0 P1=0 P2=0 P3=0） |
| 门禁实跑 | `check_test_gate.py --projects dict_build_py --run` | 通过（exit 0，85 passed + CLI 冒烟） |

- 复验人：治理侧/审计会话（待指派，本会话为自审方，不代签）｜复验日期：待定｜结论：**待复验**（自审不替代 L2）
- 签字：不需要人工 md 签字；验收结论以治理仓 `reports/CURRENT.md` 与审计台账为准（AUD-27）。

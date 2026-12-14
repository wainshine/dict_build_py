# HANDOVER

> 会话代际交接文档。接手先读本文件，再读 [AGENTS.md](./AGENTS.md)、[CONTRACTS.md](./CONTRACTS.md)。
> 本文件记「工作现场」；已发布变更记 [CHANGELOG.md](./CHANGELOG.md)；开发规范与设计不变量见 [README.md](./README.md)「测试与验证（开发与接手）」。

> 文档ID：`DBP-HO-001`｜状态：生效｜归属：主会话｜更新：2026-12-14 21:08
> 更新者：`lead`（DSH 主会话）｜session_type：编码（review-1214 存量项目自审整改）
> session-id：`review-1214/dict_build_py/lead`｜goal：review-1214 自审→自修→自验并交付回执｜下一步执行者：主会话（回执复验/代签由治理侧或审计会话执行）
> writer/until：`lead` / `2026-12-14 23:00`｜known_gaps：契约消费方未签收；产物写盘非原子（P3）；本地门禁无静态检查/lint（P3）；docs/ 未建（B-lite 豁免）；r02/W2 代签仍待治理侧；registry health=warn 待治理侧复验
> audit-round：`review-1214`｜audit-baseline：`e11936e`（本轮自审对象 commit；上一轮回执 `audit/review-1213/AUDIT-RECEIPT.md`）
> 关联：[README](./README.md)、[AGENTS](./AGENTS.md)、[CONTRACTS](./CONTRACTS.md)、[CHANGELOG](./CHANGELOG.md)、[上一轮回执](./audit/review-1213/AUDIT-RECEIPT.md)、[本轮回执](./audit/review-1214/AUDIT-RECEIPT.md)

## 1. 状态快照

| 项 | 值 |
|---|---|
| 当前版本 | `1.4.2`（唯一源 `pyproject.toml`；副本 `dict_build/__init__.py`、README 头、CHANGELOG 已同步） |
| Git 分支 / HEAD | `main` / `400473b`（review-1214 差异核对提交；本回执附记随收口提交落盘，HEAD 以 `git log -1` 为准） |
| 未提交改动 | 无（整改提交 `c81fdeb`、`79bba4e`、`4087532`、`400473b`；本回执附记随收口提交落盘） |
| 版本域 | 产品版本（`1.4.2`；发版由业主签字） |
| 最近一次验证 | `bash scripts/check.sh` → exit 0（85 passed + CLI 冒烟，2026-12-14）；`project_selfcheck` → PASS（2026-12-14） |
| 已知失败/报错 | 本机无 `python` 命令（`python -m ...` → exit 127）；README/CONTRACTS 用法与验证命令已统一 `python3` |
| 后台任务 | 无 |
| 环境状态 | Python 3.14.2（`python3`）；依赖已装（pytest/jieba 可跑）；无需凭据或环境变量 |

**未提交改动明细**：

```text
无（整改、收口与差异核对提交后工作区 clean；本回执附记随收口提交落盘）
```

**最近完成的事**（按时间倒序，只写结果）：

1. review-1214 自审→自修→自验：[回执](./audit/review-1214/AUDIT-RECEIPT.md) B-01~B-06 闭环，AGENTS/CONTRACTS/README/CHANGELOG/HANDOVER 对齐现行规范，全门禁复跑通过（2026-12-14）；差异核对按 `docs/14` §14.3.1 步骤 6 补 AGENTS/README 本轮 review-1214 标识，回执 §7 附记
2. review-1213 自审→自修→自验：[回执](./audit/review-1213/AUDIT-RECEIPT.md) A-01~A-07 闭环，全门禁复跑通过（2026-12-13）
3. 复跑契约最小样例（CONTRACTS §8）：输出与样例逐字节一致（2026-12-14）
4. 写 [audit/r02/AUDIT-RECEIPT.md](./audit/r02/AUDIT-RECEIPT.md)：TST-14 闭环证据（门禁 exit 0、失败路径 exit 4、`check_test_gate --run` pass）— r02
5. 新增 [scripts/check.sh](./scripts/check.sh) 本地门禁（TST-14）：pytest 全量 + CLI 冒烟，失败非 0；实跑 exit 0 — W2

## 2. 待办

| 优先级 | 事项 | 下一步动作（可直接执行） | 验收标准 | 阻塞/依赖 |
|---|---|---|---|---|
| P2 | 契约消费方签收 | 主会话向 dict_seg/dict_ner 发跨仓工单；签收后 CONTRACTS §5 升 stable | 两仓回执 + CONTRACTS §9 签收列更新 | 需主会话/消费方 |
| P2 | r02/W2 代签 | 治理侧跑 `python3 ../yiAgent/scripts/check_test_gate.py --projects dict_build_py --run` 并回写 `reports/w2-scan` | TST-14 状态显示已闭环 | 治理仓 |
| P2 | docs/ 目录档位 | 维持 B-lite 则豁免；升 B 档则补 `docs/README.md` 文档地图 | 派发单消项或 registry 档位更新 | 治理仓 |
| P2 | B-lite 体积口径 | 治理侧修 `audit_projects.py` 的 du（排除 `.git`）并统一 docs/01「或/且」表述 | 体积判定不再随打包状态抖动 | 治理仓，非本仓权限 |
| P3 | review-1213/1214 回执复验 | 审计/治理侧只读复跑回执 §3 命令 | 复验状态更新（自审不替代 L2） | 治理侧 |
| P3 | classifiers 补 3.14 | 下个版本加 pyproject classifier 与 CI 3.14（可选） | pyproject + CI 矩阵更新 | 发布时 |

## 3. 决策与坑

只记会影响下一次会话的取舍与坑；过程叙事不写。

### 3.1 决策

| ID | 决策 | 原因 |
|---|---|---|
| 2026-12-14 | review-1214 沿用本地 main 提交（不 push），回执统一 `audit/review-1214/`；整改、交接刷新、回执收口分三次提交 | 任务边界与 D-031 证据内嵌；回执需引用整改 commit；D-033 允许存量整改在本地 main 提交 |
| 2026-12-14 | AGENTS Git 口径改为 D-032/GIT-14：只禁 pull/push/reset/checkout/改历史，本地 commit 允许（作者 yiAgent + AI-Harness/AI-Model） | 项目仓 AGENTS 与治理现行口径对齐，避免后续会话误拒合规本地提交 |
| 2026-12-14 | 差异核对：按 docs/14 §14.3.1 步骤 6 把 review-1214 写入 AGENTS Git 口径与 README 测试/门禁声明 | 治理新增本轮文档同步要求；回执/HANDOVER 已为 review-1214，仅补 AGENTS/README 缺口 |
| 2026-12-13 | 验证命令统一 `python3`（Windows 注明用 `python`） | 本机只有 `python3`，原 `python -m ...` 复现即 exit 127；回执要求命令可独立运行 |
| 2026-12-13 | review-1213 结论写「自审（L1）」，复验状态「待复验」 | 自审不替代 L2；不给自己审计的对象签字 |
| 2026-12-01 | 不建 `docs/`，用 README「文档」表作 B-lite 文档地图 | registry `doc_profile: B-lite`；docs/01 §2.1 定义 B-lite 不强制 docs 地图 |
| 2026-12-01 | CONTRACTS 标 experimental、消费方待签收 | registry 登记 downstream，但无接线证据、无签收；不能单方面承诺 stable |
| 2026-12-01 | W1 只改文档，不动业务代码/数据/测试默认值 | W1 范围是文档整改；三项 P2 无需改代码即可闭环或消项 |

### 3.2 坑（隐性知识，最重要）

| 症状 | 触发条件 | 原因 | 规避/解决 | 状态 |
|---|---|---|---|---|
| `python -m ...` → `bash: python: command not found`（exit 127） | 照 HANDOVER/AGENTS 旧命令执行 | 本机只装了 `python3`（3.14.2），无 `python` 别名 | 命令统一 `python3`；门禁 `bash scripts/check.sh` 自动探测 python3/python | 已修（2026-12-13） |
| B-lite 被判「worktree 2676KB > 2MB」后又变 1796KB | 跑 `audit_projects.py` | 脚本 `du -sk 仓根` 把 `.git` 计入；开工时 `.git` 1520KB（松散对象未打包），提交后 620KB（pack 331KB），体积随打包状态波动 | 核实用 `du -sk * .[!.]*` 排除 `.git`；口径由治理侧修 | 治理侧待修 |
| `du --exclude` 报错 | macOS 上照搬 GNU 参数 | BSD du 无 `--exclude` | 用 `du -sk * .[!.]*`，或 `du -sk .git` 单看 | 规避 |
| 输出可能半截 | 进程在写产物时被 kill | `_write_output` 直接写目标文件，非 `os.replace` 原子写 | 以退出码判断、重跑覆盖；`--work-dir` 续跑；已写入 CONTRACTS §6 | 未修（P3） |
| HANDOVER 不合格 | 旧版自造段名（当前状态/欠账清单） | DOC-04 要求五段标题固定 | 本文件按五段维护；用 `check_handover.py` 自检 | 已修 |
| 提交信息无法追溯 | 旧历史多为「更新」 | 历史习惯；不改写旧提交 | 新提交按 `type(scope): 中文主题` + body 问题ID/验证；作者 `yiAgent` + AI trailer（GIT-12/GIT-14） | 规避 |
| 治理扫描显示 gate=missing | 跑 `check_test_gate.py`（默认只探测） | 它只找 `make ci`/`scripts/check.sh`/`package.json`，探测≠执行 | 用 `--run` 实跑；本仓已补 `scripts/check.sh` | 已修（W2/TST-14） |
| HANDOVER 缺「未提交改动明细」块 | review-1213 收口提交只改部分段 | 收口提交误删模板字段；`check_handover.py` 未对该块报错 | 按模板恢复「无」并逐段对照模板；本轮已补 | 已修（2026-12-14，未加自动检查） |

## 4. 验证命令

```bash
bash scripts/check.sh                                       # 期望：OK，退出码 0（pytest 全绿 + CLI 冒烟；约 4 秒）
python3 -m pytest tests/ -q                                 # 期望：全部通过，退出码 0（Windows 无 python3 用 python）
python3 -m dict_build --help                                # 期望：退出码 0，列出全部参数
python3 ../yiAgent/scripts/check_handover.py --projects dict_build_py   # 期望：不合格 0
python3 ../yiAgent/scripts/check_links.py --root .          # 期望：未发现断链
python3 ../yiAgent/scripts/check_secrets.py --path .        # 期望：未发现风险
python3 ../yiAgent/scripts/check_drift.py --projects dict_build_py      # 期望：漂移 0 项
python3 ../yiAgent/scripts/project_selfcheck.py --project dict_build_py --json   # 期望：result=PASS
cd ../yiAgent && python3 scripts/audit_projects.py --projects dict_build_py --no-write --fail-on none   # 期望：问题 0 项
```

| 验证项 | 期望结果 | 上次结果 |
|---|---|---|
| 本地门禁 | `bash scripts/check.sh` → exit 0 | 2026-12-14 通过（85 passed，4.9s） |
| 单元测试 | 全部通过 | 2026-12-14 通过 |
| 契约样例 | CONTRACTS §8 输出与样例一致 | 2026-12-14 通过（逐字节 diff 一致） |
| HANDOVER 五段/字段 | 不合格 0 | 2026-12-14 通过 |
| 治理自检 | `project_selfcheck` result=PASS | 2026-12-14 通过（head 400473b，dirty=false，P0/P1/P2=0） |
| 链接/凭据/漂移 | 无断链、无风险、0 漂移 | 2026-12-14 通过 |

## 5. 下一步第一个动作

**动作**：治理侧/审计会话按本轮 review-1214 回执（`audit/review-1214/AUDIT-RECEIPT.md`）§3 只读复跑（`bash scripts/check.sh`、`python3 ../yiAgent/scripts/project_selfcheck.py --project dict_build_py --json`），并把 r02/W2 的 TST-14 代签一并收口。

**为什么是它**：本轮 review-1214 仍是自审（L1），复验状态只能由治理侧改为已通过；r02 的 TST-14 代签也还挂在治理侧，二者是本仓当前仅剩的验收动作。

**做完后的预期状态**：回执复验状态更新；`reports/w2-scan` 中 dict_build_py 的 gate 显示 ok；HANDOVER §2 删除对应两条。

**如果做不下去**：先跑 `git log --oneline -3` 与 `git status --porcelain` 收集现场，把阻塞写进本文件 §2，不要先改代码。

---

## 交接自检（结束会话前逐项确认）

- [x] 第 1 节的时间、版本、分支、验证结果是 2026-12-14 真实跑出来的。
- [x] 第 2 节 P0 条目为空（无 P0），P2 已写清阻塞与责任方。
- [x] 新踩的坑已写入第 3.2 节，正在处理的坑标注状态。
- [x] 第 4 节命令复制即可运行（`python3` 已实跑）。
- [x] 第 5 节只留一个动作，下一个会话不需要读历史会话记录就能执行。
- [x] audit-round / audit-baseline 已更新（基线填本轮对象 commit `e11936e`）。

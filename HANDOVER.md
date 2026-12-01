# HANDOVER

> 会话代际交接文档。接手先读本文件，再读 [AGENTS.md](./AGENTS.md)、[CONTRACTS.md](./CONTRACTS.md)。
> 本文件记「工作现场」；已发布变更记 [CHANGELOG.md](./CHANGELOG.md)；开发规范与设计不变量见 [README.md](./README.md)「开发与接手」。

> 文档ID：`DBP-HO-001`｜状态：生效｜归属：主会话｜更新：2026-12-01
> 更新者：编码会话（lead）｜session_type：编码（W2 本地门禁整改）
> goal：完成 W2 TST-14 本地门禁整改并交付 r02 审计回执
> writer/until：lead / 2026-12-01（同一时间窗只允许一个写者）
> audit_round：r02｜audit_baseline：`67a4f00ae12249726500461091d3796a7ed307a5`（W2 开工基线，2026-12-01）
> known_gaps：本地门禁仅 pytest + CLI 冒烟，无静态检查/lint（TST-14 最低要求，P3 可选）；docs/ 未建（B-lite 不要求，治理侧待办）；B-lite 体积判定把 .git 计入（波动风险）；契约消费方未签收；产物写盘非原子

## 1. 状态快照

| 项 | 值 |
|---|---|
| 版本 | `1.4.2`（唯一源 `pyproject.toml`；副本 `dict_build/__init__.py`、README 头、CHANGELOG 一致） |
| 分支 / HEAD | `main` / 本轮 W2 整改提交（`git log -1`） |
| 未提交改动 | 无（W2 门禁批 + r02 回执均已提交） |
| 最近验证 | `bash scripts/check.sh` → 退出码 0（85 passed，2026-12-01）；`check_test_gate.py --run` → pass；`audit_projects.py` → 问题 0 项；`check_handover.py` 不合格 0 |
| 后台任务 | 无 |
| 环境 | Python 3.14.2 本机；依赖已装（pytest 可跑）；无需凭据 |

**最近完成**（按时间倒序，只写结果）：

1. 写 [audit/r02/AUDIT-RECEIPT.md](./audit/r02/AUDIT-RECEIPT.md)：TST-14 闭环证据（门禁 exit 0、失败路径 exit 4、`check_test_gate --run` pass）— r02 回执
2. 新增 [scripts/check.sh](./scripts/check.sh) 本地门禁（TST-14）：pytest 全量 + CLI 冒烟，失败非 0；实跑 exit 0 — W2
3. 写 [audit/r01/AUDIT-RECEIPT.md](./audit/r01/AUDIT-RECEIPT.md)：W1 3 项 P2 逐条状态与证据；口径校正 `6f22bcb` — r01 回执
4. 新增 [CONTRACTS.md](./CONTRACTS.md)（6 列 TSV 契约、不变量、失败模式、最小样例；experimental 待签收）— W1/M-P2-2
5. 新增 [AGENTS.md](./AGENTS.md)（57 行，B-lite 版：3 条红线 / 停问条件 / 验证命令）— W1/M-P1-1

## 2. 待办

| 优先级 | 事项 | 下一步动作 | 验收标准 | 阻塞/依赖 |
|---|---|---|---|---|
| P2 | 契约消费方签收 | 主会话向 dict_seg/dict_ner 发跨仓工单；签收后 CONTRACTS §5 升 stable | 两仓回执 + CONTRACTS §9 签收列更新 | 需主会话/消费方 |
| P2 | docs/ 目录（M-P2-1） | 主会话裁决档位：维持 B-lite 则豁免；升 B 则补 docs/README.md 文档地图 | 派发单消项或 registry 档位更新 | 治理仓 registry |
| P2 | B-lite 体积口径 | 治理侧修 `audit_projects.py` 的 du（应排除 .git）并统一 docs/01「或/且」表述 | 该仓 doc_profile P2 不再随打包状态抖动 | 治理仓，非本仓权限 |
| P3 | classifiers 补 3.14 | 下个版本顺手加 pyproject classifier 与 CI 3.14（可选） | pyproject + CI 矩阵更新 | 发布时 |

## 3. 决策与坑

只记会影响下一次会话的取舍与坑；过程叙事不写。

### 3.1 决策

| ID | 决策 | 原因 |
|---|---|---|
| 2026-12-01 | 不建 `docs/`，用 README「文档」表作 B-lite 文档地图 | registry `doc_profile: B-lite`；docs/01 §2.1 定义 B-lite 不强制 docs 地图 |
| 2026-12-01 | CONTRACTS 标 experimental、消费方待签收 | registry 登记 downstream，但无接线证据、无签收；不能单方面承诺 stable |
| 2026-12-01 | 只改文档，不动业务代码/数据/测试默认值 | W1 范围是文档整改；三项 P2 无需改代码即可闭环或消项 |

### 3.2 坑

| 症状 | 触发条件 | 原因 | 规避/解决 | 状态 |
|---|---|---|---|---|
| B-lite 被判「worktree 2676KB > 2MB」后又变 1796KB | 跑 `audit_projects.py` | 脚本 `du -sk 仓根` 把 `.git` 计入；开工时 `.git` 1520KB（松散对象未打包），提交后 620KB（pack 331KB），故体积随打包状态波动 | 核实用 `du -sk * .[!.]*` 排除 `.git`；口径由治理侧修 | 治理侧待修 |
| `du --exclude` 报错 | macOS 上照搬 GNU 参数 | BSD du 无 `--exclude` | 用 `du -sk * .[!.]*`，或 `du -sk .git` 单看 | 规避 |
| 输出可能半截 | 进程在写产物时被 kill | `_write_output` 直接写目标文件，非 `os.replace` 原子写 | 以退出码判断、重跑覆盖；`--work-dir` 续跑；已写入 CONTRACTS §6 | 未修（P3） |
| HANDOVER 不合格 | 旧版自造段名（当前状态/欠账清单） | DOC-04 要求五段标题固定 | 本文件已按五段重写；用 `check_handover.py` 自检 | 已修 |
| 提交信息无法追溯 | 旧历史多为「更新」 | 历史习惯；不改写旧提交 | 新提交按 `docs(w1): ...` + body 问题ID/验证 | 规避 |
| 治理扫描显示 gate=missing | 跑 `check_test_gate.py`（默认只探测） | 它只找 `make ci`/`scripts/check.sh`/`package.json`，探测≠执行 | 用 `--run` 实跑；本仓已补 `scripts/check.sh` | 已修（W2/TST-14） |

## 4. 验证命令

```bash
bash scripts/check.sh                                       # 期望：OK，退出码 0（pytest 85 passed + CLI 冒烟）
python -m pytest tests/ -q                                  # 期望：85 passed，退出码 0
python -m dict_build --help                                 # 期望：退出码 0，列出全部参数
python3 ../yiAgent/scripts/check_handover.py --projects dict_build_py   # 期望：不合格 0
python3 ../yiAgent/scripts/check_links.py --root .          # 期望：未发现断链
python3 ../yiAgent/scripts/check_secrets.py --path .        # 期望：未发现风险
python3 ../yiAgent/scripts/check_drift.py --projects dict_build_py      # 期望：漂移 0 项
cd ../yiAgent && python3 scripts/audit_projects.py --projects dict_build_py --no-write --fail-on none
```

| 验证项 | 期望结果 | 上次结果 |
|---|---|---|
| 本地门禁 | `bash scripts/check.sh` → exit 0 | 2026-12-01 通过 |
| 单元测试 | 85 passed | 2026-12-01 通过 |
| HANDOVER 五段/字段 | 不合格 0 | 2026-12-01 通过 |
| 治理审计（只读） | P0=0 P1=0；P2 0 项 | 2026-12-01 通过 |
| 链接/凭据/漂移 | 无断链、无风险、0 漂移 | 2026-12-01 通过 |

## 5. 下一步第一个动作

**动作**：主会话/治理仓按 W2 `ACCEPTANCE` 对本仓 r02 回执代签：跑 `bash scripts/check.sh`、`python3 ../yiAgent/scripts/check_test_gate.py --projects dict_build_py --run`，抽样复核 W2 commit `2f50fdc`，并把 `reports/w2-scan` 的 TST-14 状态回写为已闭环。

**为什么是它**：TST-14 是 W2 三项剩余硬缺口之一；回执未复验前不算闭环（AUD-12/13）。

**做完后的预期状态**：r02 复验结论改为「已通过」；W2 汇总/验收台账中 dict_build_py 的 gate 显示 ok。

**如果做不下去**：先跑 `git log --oneline -3` 与 `git status --porcelain` 收集现场，把阻塞写进本文件 §2，不要先改代码。

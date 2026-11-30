# HANDOVER

> 会话代际交接文档。接手先读本文件，再读 [AGENTS.md](./AGENTS.md)、[CONTRACTS.md](./CONTRACTS.md)。
> 本文件记「工作现场」；已发布变更记 [CHANGELOG.md](./CHANGELOG.md)；开发规范与设计不变量见 [README.md](./README.md)「开发与接手」。

> 文档ID：`DBP-HO-001`｜状态：生效｜归属：主会话｜更新：2026-12-01
> 更新者：编码会话（lead）｜session_type：编码（W1 非代码整改）
> goal：完成 W1 文档整改（AGENTS/CONTRACTS/HANDOVER/README/CHANGELOG/.gitignore）并交付 r01 审计回执
> writer/until：lead / 2026-12-01（同一时间窗只允许一个写者）
> audit_round：r01｜audit_baseline：`832e0ec693753652ea32f3b1f92780c9838bca95`（W1 开工基线，2026-12-01）
> known_gaps：docs/ 目录未建（B-lite 不要求，治理侧待办）；B-lite 体积判定把 .git 计入；契约消费方未签收；产物写盘非原子

## 1. 状态快照

| 项 | 值 |
|---|---|
| 版本 | `1.4.2`（唯一源 `pyproject.toml`；副本 `dict_build/__init__.py`、README 头、CHANGELOG 一致） |
| 分支 / HEAD | `main` / 本轮 W1 整改提交（`git log -1`） |
| 未提交改动 | 无（本批随本次提交入库；开工基线见 `/tmp/dict_build_py-baseline.txt`） |
| 最近验证 | `python -m pytest tests/ -q` → 85 passed（2026-12-01）；`check_handover.py` 通过 |
| 后台任务 | 无 |
| 环境 | Python 3.14.2 本机；依赖已装（pytest 可跑）；无需凭据 |

**最近完成**（按时间倒序，只写结果）：

1. 新增 [AGENTS.md](./AGENTS.md)（57 行，B-lite 版：3 条红线 / 停问条件 / 验证命令）— M-P1-1
2. 新增 [CONTRACTS.md](./CONTRACTS.md)（6 列 TSV 契约、不变量、失败模式、最小样例；experimental 待签收）— M-P2-2
3. 本文件按五段式重写，补 session_type/goal/known_gaps/audit_round/audit_baseline — DOC-04
4. README 增「文档」地图与契约指针；CHANGELOG 记 `[Unreleased]`；.gitignore 补凭据/编辑器/构建层 — GIT-01

## 2. 待办

| 优先级 | 事项 | 下一步动作 | 验收标准 | 阻塞/依赖 |
|---|---|---|---|---|
| P2 | r01 审计回执 | 写 `audit/r01/AUDIT-RECEIPT.md`：问题ID → 文件 → commit → 验证命令/输出 | 回执含三项 P2 逐条状态与证据 | 本会话收尾批 |
| P2 | 契约消费方签收 | 主会话向 dict_seg/dict_ner 发跨仓工单；签收后 CONTRACTS §5 升 stable | 两仓回执 + CONTRACTS §9 签收列更新 | 需主会话/消费方 |
| P2 | M-P2-doc_profile（B-lite 资格） | 治理侧修 `audit_projects.py` 的体积口径（应排除 .git）并统一 docs/01「或/且」表述 | 该仓 `audit_projects.py` 的 doc_profile P2 归零 | 治理仓，非本仓权限 |
| P2 | docs/ 目录（M-P2-1） | 主会话裁决档位：维持 B-lite 则豁免；升 B 则补 docs/README.md 文档地图 | 派发单消项或 registry 档位更新 | 治理仓 registry |
| P3 | classifiers 补 3.14 | 下个版本顺手加 pyproject classifier 与 CI 3.14（可选） | pyproject + CI 矩阵更新 | 发布时 |

## 3. 决策与坑

只记会影响下一次会话的取舍与坑；过程叙事不写。

### 3.1 决策

| ID | 决策 | 原因 |
|---|---|---|
| 2026-12-01 | 不建 `docs/`，用 README「文档」表作 B-lite 文档地图 | registry `doc_profile: B-lite`；docs/01 §2.1 定义 B-lite 不强制 docs 地图 |
| 2026-12-01 | CONTRACTS 标 experimental、消费方待签收 | registry 登记 downstream，但无接线证据、无签收；不能单方面承诺 stable |
| 2026-12-01 | 只改文档，不动业务代码/数据/测试默认值 | W1 范围是文档整改；三项 P2 无需改代码即可闭环或转治理 |

### 3.2 坑

| 症状 | 触发条件 | 原因 | 规避/解决 | 状态 |
|---|---|---|---|---|
| B-lite 被判「worktree 2676KB > 2MB」 | 跑 `audit_projects.py` | 脚本 `du -sk 仓根` 把 `.git`（1.5MB）计入；实际工作区约 1.1MB | 核实用 `du -sk * .[!.]*` 排除 `.git`；口径由治理侧修 | 治理侧待修 |
| `du --exclude` 报错 | macOS 上照搬 GNU 参数 | BSD du 无 `--exclude` | 用 `du -sk * .[!.]*`，或 `du -sk .git` 单看 | 规避 |
| 输出可能半截 | 进程在写产物时被 kill | `_write_output` 直接写目标文件，非 `os.replace` 原子写 | 以退出码判断、重跑覆盖；`--work-dir` 续跑；已写入 CONTRACTS §6 | 未修（P3） |
| HANDOVER 不合格 | 旧版自造段名（当前状态/欠账清单） | DOC-04 要求五段标题固定 | 本文件已按五段重写；用 `check_handover.py` 自检 | 已修 |
| 提交信息无法追溯 | 旧历史多为「更新」 | 历史习惯；不改写旧提交 | 新提交按 `docs(w1): ...` + body 问题ID/验证 | 规避 |

## 4. 验证命令

```bash
python -m pytest tests/ -q                                  # 期望：85 passed，退出码 0
python -m dict_build --help                                 # 期望：退出码 0，列出全部参数
python3 ../yiAgent/scripts/check_handover.py --projects dict_build_py   # 期望：不合格 0
python3 ../yiAgent/scripts/check_links.py --root .          # 期望：未发现断链
python3 ../yiAgent/scripts/check_secrets.py --path .        # 期望：未发现风险
cd ../yiAgent && python3 scripts/audit_projects.py --projects dict_build_py --no-write --fail-on none
```

| 验证项 | 期望结果 | 上次结果 |
|---|---|---|
| 单元测试 | 85 passed | 2026-12-01 通过 |
| HANDOVER 五段/字段 | 不合格 0 | 2026-12-01 通过 |
| 治理审计（只读） | P0=0 P1=0；P2 仅剩 doc_profile（治理侧） | 2026-12-01 待复跑 |
| 链接/凭据 | 无断链、无风险 | 2026-12-01 通过 |

## 5. 下一步第一个动作

**动作**：写并提交 `audit/r01/AUDIT-RECEIPT.md`，逐条记录 M-P1-1、M-P2-2、M-P2-doc_profile 的状态、修改文件、commit 与验证输出；提交后再跑一次 §4 全部命令，确认 `git status --porcelain` 为空。

**为什么是它**：派发单完成定义要求回执先于交付；没有回执视为未修复（AUD-12）。

**做完后的预期状态**：`git log -1 --format=%H -- audit/r01/AUDIT-RECEIPT.md` 等于 `git rev-parse HEAD`；P2 两项已闭环、一项转治理待办。

**如果做不下去**：先跑 `python3 ../yiAgent/scripts/check_handover.py --projects dict_build_py` 与 `git status --porcelain` 收集现场，把阻塞写进本文件 §2，不要先改代码。

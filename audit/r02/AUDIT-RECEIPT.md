# dict_build_py 审计回执 — 2026-12-01（W2 本地门禁）

> 回执ID：`RCPT-DBP-20261201-02`｜对应扫描：`yiAgent/reports/w2-scan/SUMMARY.md` 与 `prompts/dict_build_py.md`（W2）
> 审计轮次：`r02`｜整改执行：编码会话 `lead`（DeepSeek Harness）｜回执提交：2026-12-01｜复验状态：**待复验**
> 整改基线：`67a4f00ae12249726500461091d3796a7ed307a5`（W1 交付 HEAD / W2 开工基线）｜W2 内容提交：`2f50fdc`（`chore(w2): 补本地门禁 scripts/check.sh`）
> 交付 HEAD：`git log -1 --format=%H -- audit/r02/AUDIT-RECEIPT.md`（本回执提交即 HEAD，与 `git rev-parse HEAD` 相等）
> 范围：只新增本地门禁脚本并在文档登记；无业务逻辑、业务数据、依赖、版本号变更。

## 1. 整改总览

| 项 | 数量 | 说明 |
|---|---|---|
| W2 扫描问题 | 1 | **TST-14（P2）**：无本地门禁（只有平台 CI，不算本地门禁） |
| 已闭环 | 1 | `scripts/check.sh` + HANDOVER/README/AGENTS/CHANGELOG 登记 |
| 未整改 | 0 | — |
| 申请豁免 | 0 | — |
| P0 / P1 | 0 / 0 | W2 扫描对本仓无 P0/P1 |

一句话结论：TST-14 已闭环——本地门禁 `bash scripts/check.sh` 实跑 exit 0（pytest 85 passed + CLI 冒烟），失败路径 exit 4，治理检测 `check_test_gate.py --run` 判 pass；审计 0 项、handover/drift/links/secrets 全通过。

## 2. 整改明细

| 问题ID | 等级 | 改了什么 | 修改文件 | commit | 验证命令 | 实际结果 | 自查结论 |
|---|---|---|---|---|---|---|---|
| TST-14 | P2 | 新增 `scripts/check.sh`：`set -euo pipefail`，先被 `cd` 到仓根，依次跑 `pytest tests/ -q` 与 `python -m dict_build --help`，任一步失败非 0 退出；支持把参数透传给 pytest。HANDOVER/README/AGENTS/CHANGELOG 登记门禁命令 | `scripts/check.sh`; `HANDOVER.md`; `README.md`; `AGENTS.md`; `CHANGELOG.md` | `2f50fdc` | `bash scripts/check.sh`；`bash scripts/check.sh --definitely-invalid`；`check_test_gate.py --projects dict_build_py --run` | exit 0（85 passed + CLI OK）；失败路径 exit 4；治理检测 pass | 已闭环 |

> commit 列指 W2 内容提交；回执自身提交见头部「交付 HEAD」。

## 3. 逐条证据

### TST-14（本地门禁缺失）

- **原问题**（W2 扫描）：无 `scripts/check.sh`、无 Makefile `ci`、无 package script；`.github/workflows/test.yml` 属平台 CI，不算本地门禁（`check_test_gate=missing`）。
- **整改后证据 1：门禁成功路径（实际执行）**

```text
$ bash scripts/check.sh
==> Python: Python 3.14.2
==> [1/2] pytest tests/ -q
........................................................................ [ 84%]
.............                                                            [100%]
85 passed, 1 warning in 3.39s
==> [2/2] CLI 冒烟: python -m dict_build --help
==> OK: 本地门禁通过

EXIT: 0
```

- **整改后证据 2：失败路径确实非 0（防止"门禁永远绿"）**

```text
$ bash scripts/check.sh --definitely-invalid
ERROR: usage: python3 -m pytest [options] [file_or_dir] [file_or_dir] [...]
python3 -m pytest: error: unrecognized arguments: --definitely-invalid

EXIT: 4
```

- **整改后证据 3：治理检测实际执行（不是只探测）**

```text
$ cd ../yiAgent && python3 scripts/check_test_gate.py --projects dict_build_py --run
check_test_gate 1.0.0｜项目 1｜缺门禁/失败 0
  — dict_build_py: bash scripts/check.sh → exit 0
    （85 passed, 1 warning in 3.46s / ==> [2/2] CLI 冒烟: python -m dict_build --help / ==> OK: 本地门禁通过）

EXIT: 0
```

- **门禁覆盖范围**：pytest 全量（85 个）+ CLI `--help` 冒烟；不含 lint/静态类型检查（TST-14 只要求一条可判定门禁，lint 为 P3 可选，已记入 HANDOVER `known_gaps`）。
- **回归**：本次未改 `dict_build/` 与 `tests/` 任何一行，测试数量与结果不变（85 passed）。

## 4. 未闭环与豁免

无未闭环项、无豁免申请。

| 问题ID | 状态 | 卡点 | 计划完成 | 申请豁免？ |
|---|---|---|---|---|
| （无） | — | — | — | 否 |

## 5. 安全 / 隐私与边界

- `check_secrets.py --path .` → **未发现凭据/密钥/隐私风险**；本批未读取或打印任何密钥、`.env`、`llm_config.json`、`sign_auth.json`、PII。
- 未改动业务数据：`data/`、`raw/`、`outputs/`、模型文件、外挂盘均未触碰；`scripts/check.sh` 只执行只读检查。
- 未修改 `yiAgent`、未改 registry/ACCEPTANCE、未 push、未建/切分支、未 amend/rebase。
- W2 汇总 §3 的 secrets 风险涉及其他仓（name_tag/yiLoRA/guangeti 等），不在本仓处理范围。

## 6. 审计方复验

| 复验项 | 做法 | 结果 |
|---|---|---|
| 门禁成功路径 | `bash scripts/check.sh` | exit 0；85 passed；CLI OK |
| 门禁失败路径 | `bash scripts/check.sh --definitely-invalid` | exit 4（非 0） |
| 治理门禁检测 | `cd ../yiAgent && python3 scripts/check_test_gate.py --projects dict_build_py --run` | 缺门禁/失败 0 |
| 文档登记 | `grep -c "bash scripts/check.sh"` 于 HANDOVER/README/AGENTS | HANDOVER 4 / README 1 / AGENTS 1，均含门禁命令 |
| 无回归 | `git diff 67a4f00..HEAD -- dict_build tests` | 无输出（未动业务代码/测试） |
| 无新增问题 | `audit_projects.py --projects dict_build_py --no-write` | 0 项（P0=0 P1=0 P2=0 P3=0） |

### 6.1 交付 HEAD 核验

```bash
cd /Users/wainshine/newAI/dict_build_py
git status --porcelain                      # 期望：空
git log -1 --format=%H -- audit/r02/AUDIT-RECEIPT.md
git rev-parse HEAD                          # 期望：与上一行相等
```

> 说明：commit 哈希由提交内容决定，回执无法在提交前写入自身哈希；两命令输出相等即满足交付定义，实测值见交付回报。

- 复验人：待审计会话/主会话｜复验日期：待定｜结论：**待复验**
- 签字：待业主/审计负责人；按 W2 ACCEPTANCE 由治理仓代签，审计方不得对自己整改的内容签字。

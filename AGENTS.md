# AGENTS.md — dict_build_py Agent 准则

> 文档ID：`DBP-AGT-001`｜状态：生效 v1.2｜归属：主会话｜生效：2026-12-01（v1.1 2026-12-13；v1.2 2026-12-14）
> 适用范围：任何 Agent（DeepSeek Harness / OpenCode / ZCode / 子智能体）在本仓工作。开工前先读完本文件。

## 0. 你所在的位置

- 本仓：从原始中文文本统计发现新词、输出领域词典的 CLI 工具；不做分词服务，不做模型训练。
- 上游：使用者提供的语料文件 → **本仓** → 下游 `dict_seg`、`dict_ner`（registry 登记，消费方签收待定）。产物契约见 [CONTRACTS.md](./CONTRACTS.md)。
- 只在 `/Users/wainshine/newAI/dict_build_py` 内写；`../yiAgent` 与其它项目仓只读。治理规范入口：`../yiAgent/AGENTS.md`、`../yiAgent/docs/QUICKSTART.md`。

## 1. 必读顺序（不得跳读）

1. 本文件（纪律与停问条件）。
2. [HANDOVER.md](./HANDOVER.md)（当前状态、待办、坑）。
3. [CONTRACTS.md](./CONTRACTS.md)（产物 6 列 TSV、不变量、兼容承诺）。
4. [README.md](./README.md)「测试与验证（开发与接手）」节（设计不变量、版本号规则）。
5. 要改的模块与 `tests/test_extract.py`；先跑 §5 验证命令。

## 2. 角色与责任边界

| 角色 | 可以做 | 不可以做 |
|---|---|---|
| 业主（人） | 需求拍板、发版签字、隐私裁决、破坏性操作批准 | 被要求做可自动化的检查 |
| 主会话 | 维护 AGENTS/HANDOVER/CHANGELOG/CONTRACTS、派活、验收 | 把结论性内容交给编码会话代写 |
| 编码会话 | 按授权实现、写测试、更新模块文档 | 改 SSOT 结论、擅自发版、写跨仓 |
| 审计会话 | 只读核查、按规则判定、出报告/回执 | 给自己审计的对象签字、改代码 |

## 3. 硬纪律（违反即停手并上报）

1. **凭据/隐私不入 git**：密钥、`.env`、真实个人信息（手机号/身份证/姓名-身份映射）永不提交；发现已提交 → 停手、上报、轮换，不得只删文件。
2. **只改本仓、只改授权范围**：不写 yiAgent/其它项目仓；不移动/删除业务数据与缓存；不顺手重构、不格式化无关文件。
3. **不伪造证据**：写「已验证」必须附可复现命令与真实输出；没跑就写「未验证」。
4. **文档与产物不一致即缺陷**：发现漂移同批修；不确定就查仓库，不猜路径/命令/API。

## 4. 自主推进（除 5 类停问外连续做到里程碑）

- 开工先按 HANDOVER 待办建计划；能一轮做完的独立步骤连续做完，不中途问"要继续吗"。
- 只在 5 类情况停下问：需求歧义 / 破坏性不可逆操作 / 对外发布或发版 / 隐私合规 / 跨仓架构取舍（影响 ≥2 仓接口或数据模型）。
- 其余自行决策并继续，决策写进 [HANDOVER.md](./HANDOVER.md)「决策与坑」；不以"下一步建议"结束一轮。
- Git：只禁 `pull`/`push`/`reset`/`checkout`/改历史；本地 `add`/`commit` 允许（作者 `yiAgent`，body 标 `AI-Harness:`/`AI-Model:`；格式 `type(scope): 中文主题` ≤30 字，body 写问题ID/原因/验证命令；GIT-12/GIT-14）；存量治理自审（review-1213、本轮 review-1214）可在本地 main 提交（不 push），新编码任务默认 `feat/`/`fix/` 短分支；不要求 GitHub CLI，pull 不是 commit 前置。
- 发版、打 tag 须业主签字；registry 属治理仓、本仓只读；版本唯一源是 `pyproject.toml`（VER-02），副本 `dict_build/__init__.py`、README 头、`CHANGELOG.md` 须同步。

## 5. 验证命令（交付前必跑）

```bash
bash scripts/check.sh                                    # 期望：OK，退出码 0（pytest 全绿 + CLI 冒烟）
python3 ../yiAgent/scripts/check_links.py --root .       # 期望：未发现断链
python3 ../yiAgent/scripts/check_secrets.py --path .     # 期望：未发现风险
python3 ../yiAgent/scripts/project_selfcheck.py --project dict_build_py --json  # 期望：result=PASS
```

## 6. 交付自检

- [ ] 改动只落任务范围；`git status` 只剩本任务预期改动，无意外文件。
- [ ] §5 命令全绿，证据（命令+输出+时间）内嵌回执/HANDOVER（不建 `evidence/` 目录，D-031）。
- [ ] 改接口/格式/阈值 → 已同步 [CONTRACTS.md](./CONTRACTS.md) 与 [CHANGELOG.md](./CHANGELOG.md)。
- [ ] 新增/修改链接可达；无死链、无残留模板占位符。
- [ ] HANDOVER 五段已刷新（含 audit-round/audit-baseline）；未验证项写明「未验证」与原因。

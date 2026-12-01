# AGENTS.md — dict_build_py Agent 准则

> 文档ID：`DBP-AGT-001`｜状态：生效 v1.0｜归属：主会话｜生效：2026-12-01
> 适用范围：任何 Agent（DeepSeek Harness / OpenCode / ZCode / 子智能体）在本仓工作。开工前先读完本文件。

## 0. 你所在的位置

- 本仓：从原始中文文本统计发现新词、输出领域词典的 CLI 工具；不做分词服务，不做模型训练。
- 上游：使用者提供的语料文件 → **本仓** → 下游 `dict_seg`、`dict_ner`（registry 登记，消费方签收待定）。产物契约见 [CONTRACTS.md](./CONTRACTS.md)。
- 只在 `/Users/wainshine/newAI/dict_build_py` 内写；`../yiAgent` 与其它项目仓只读。

## 1. 必读顺序（不得跳读）

1. 本文件（纪律与停问条件）。
2. [HANDOVER.md](./HANDOVER.md)（当前状态、待办、坑）。
3. [CONTRACTS.md](./CONTRACTS.md)（产物 6 列 TSV、不变量、兼容承诺）。
4. [README.md](./README.md)「开发与接手」节（设计不变量、版本号规则）。
5. 要改的模块与 `tests/test_extract.py`；先跑 §4 验证命令。

## 2. 三条红线（违反即停手并上报）

1. **凭据/隐私不入 git**：密钥、`.env`、真实个人信息（手机号/身份证/姓名-身份映射）永不提交；发现已提交 → 停手、上报、轮换。
2. **只改本仓、只改授权范围**：不写 yiAgent/其它项目仓；不移动/删除业务数据与缓存；不顺手重构、不格式化无关文件。
3. **不伪造证据**：写「已验证」必须附可复现命令与真实输出；没跑就写「未验证」。

## 3. Git 与发布纪律

- 授权任务内允许 commit：`<type>(<scope>): <中文主题≤30字>`，body 写问题ID/原因/验证命令；禁止 push、新建或切换分支、amend/rebase/force push/重写历史。
- 发版、打 tag、改 registry 只能由主会话/业主执行；版本唯一源是 `pyproject.toml`（VER-02），副本 `dict_build/__init__.py`、README 头、`CHANGELOG.md` 须同步。
- 每批先验证后提交，禁止提交红状态。

## 4. 验证命令（交付前必跑）

```bash
bash scripts/check.sh                                       # 期望：OK，退出码 0（pytest 85 passed）
python -m pytest tests/ -q                                  # 期望：85 passed
python -m dict_build --help                                 # 期望：退出码 0
python3 ../yiAgent/scripts/check_links.py --root .          # 期望：未发现断链
python3 ../yiAgent/scripts/check_secrets.py --path .        # 期望：未发现风险
```

## 5. 停问条件（只在这 5 类停下问人）

1. 需求歧义：两种理解导致不同实现，且现有文档无法裁决。
2. 破坏性操作：删/移数据、reset、批量覆盖、重写历史。
3. 对外发布：发版、打 tag、对外通知、第三方可见变更。
4. 隐私合规：真实个人信息、授权范围、数据出境。
5. 跨仓架构取舍：影响两个及以上项目的接口或数据模型。

其余情况自行决策并继续，决策与理由写进 [HANDOVER.md](./HANDOVER.md)「决策与坑」。

## 6. 交付自检

- [ ] 改动只落任务范围，`git status --porcelain` 为空。
- [ ] 测试与 §4 命令全绿，证据已写进回执/HANDOVER。
- [ ] 改接口/格式/阈值 → 已同步 [CONTRACTS.md](./CONTRACTS.md) 与 [CHANGELOG.md](./CHANGELOG.md)。
- [ ] 新增/修改链接可达；无死链、无残留模板占位符。
- [ ] 未验证项已写明「未验证」与原因。

# Changelog

本项目遵循 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.1.0/) 简式约定。

> 发布新版本时，版本号需同步更新三处：`pyproject.toml`、`dict_build/__init__.py`（fallback）、`README.md` 头部，并在本文件追加条目。

## [Unreleased]

- review-1214 存量项目自审整改（2026-12-14）：AGENTS 对齐 D-032/GIT-14 Git 边界（只禁 pull/push/reset/checkout/改历史；本地 commit 允许，作者 yiAgent + AI-Harness/AI-Model trailer）与发版/registry 权限表述，§5 补 project_selfcheck（仍≤60 行）；README 用法、CONTRACTS 命令与消费示例统一 `python3`；HANDOVER 恢复「未提交改动明细」并刷新 review-1214 交接字段；README 文档表/项目结构与 HANDOVER 登记 review-1214 回执；差异核对按 `docs/14` §14.3.1 步骤 6 将 review-1214 写入 AGENTS Git 口径与 README 测试/门禁声明（回执 §7 附记）；无代码/业务数据/依赖变更
- review-1213 存量项目自审整改（2026-12-13）：HANDOVER 补 session-id/下一步执行者/关联/未提交明细/版本域并刷新验证结果；AGENTS 按模板补角色/自主推进/硬纪律（60 行内）；验证命令统一 `python3`（本机无 `python`，原命令 exit 127）；README 补「测试与验证」「已知限制」段与 review-1213 回执指针；CONTRACTS 最小样例复跑一致；无代码/业务数据/依赖变更
- 新增本地门禁 `scripts/check.sh`（W2/TST-14）：pytest 全量 + CLI 冒烟，任一步失败非 0 退出；HANDOVER/README/AGENTS 已登记命令
- 文档体系（W1，M-P1-1 / M-P2-2）：新增 `AGENTS.md`（B-lite 版，≤60 行：角色/红线/自主推进/停问条件/验证命令）与 `CONTRACTS.md`（6 列 TSV 产物契约、不变量、失败模式、最小样例；experimental，消费方 dict_seg/dict_ner 待签收）
- `HANDOVER.md` 按五段式重写（DOC-04），补 session_type/goal/known_gaps/audit_round/audit_baseline，删除「不建 AGENTS.md」「版本号四处」等过期表述
- `README.md` 增「文档」地图与契约指针；`.gitignore` 补凭据/编辑器/构建/缓存/大文件层（GIT-01）
- 无代码、业务数据、测试默认值变更；`python -m pytest tests/ -q` 85 passed（2026-12-01 当时口径；本机现统一 `python3`，见 HANDOVER §3.2）

## [1.4.2]

- 修复 BIG5 编码检测误判（P1）：BIG5 字节按 UTF-8+replace 解码会漏出约 2% 偶然 CJK，超过旧的 0.5% 阈值导致误判为 UTF-8；现增加 U+FFFD 比率约束（受损 UTF-8 的 FFFD 率 <1%，BIG5 伪装约 45%）
- 顺带修复：严格 UTF-8 解码成功但文件已含 U+FFFD 时，不再落入 GBK 候选比较（避免被误判为 gb18030）
- 新增 4 个测试：BIG5 检测、受损 UTF-8 检测、并行熵路径（`_write_entropy_from_ngram_parallel`）、extract_words 输出降序断言
- 测试 81→85
- 文档体系：版本历史迁至 CHANGELOG.md；新增 HANDOVER.md（会话交接）；README 新增「开发与接手」节（设计不变量、CI、测试说明），修正「五步→四步」措辞与 --work-dir 互斥说明

## [1.4.1]

- 单行模式 pending 上限冲刷（修无标点巨文件 O(n²)/OOM，P1）
- 编码检测采样边界容错
- 清理死代码、manifest 统一 UTF-8、work_dir 绝对化
- sort_file_inplace 并入能力探测体系
- 测试 75→81

## [1.4.0]

- 分桶右熵 k-way merge（省一趟全量 sort）
- 桶分发多进程分片（2→workers 进程，实测 1.7×）
- merge 阶段全流式、熵并行切分按字节均衡（消除热首字倾斜）
- 分桶路径端到端 + 续跑测试
- CLI 参数范围校验
- GitHub Actions CI（Linux/macOS/Windows）
- 测试 70→75

## [1.3.0]

- 断点续跑（--work-dir/--force）、logging + --verbose/--quiet
- 磁盘预检 + --temp-dir（sort -T 同步生效）
- 熵计算 O(1) 流式化、sort 能力探测 + 双排序内存均分
- 编码检测三采样
- 单行模式跨段词召回修复、混合输入丢数据等 P0 修复
- 阈值改显式传参
- 测试 57→70

## [1.2.0]

- 哈希分桶排序（300GB n-gram 2h→20min）
- 编码检测 v5 重写
- 编码杂质过滤
- 测试 38→57

## [1.1.0]

- 熵计算并行化
- GBK/GB18030 自动检测
- worker 直写 temp 文件、背压限流

## [1.0.0]

- 首版：多进程 N-gram、系统 sort 并行、词性标注、CLI 阈值修复

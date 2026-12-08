# TL1A minibinder 同行复核包

本包包含 24 条针对 TL1A 的 RFD4-Proteina 从头设计序列。打开 `sequence-template-en_top24.xlsx` 可查看推荐顺序、原始设计 ID 和单字母氨基酸序列。相同 ID 贯穿 FASTA、指标表和结构目录。所有结合结论均为计算预测，实验亲和力、表达和活性尚待测定。

## 候选如何入选

起点为人工筛选后剩余的 50 条设计记录。仅比较有 TL1A 三聚体 A/B/C 对 binder D 整体界面评分的设计（ABC_D），要求 Rosetta ΔG_sep < 0，再按界面最小 ipSAE 降序排列。同分时优先 ΔG_sep 更负者，再按 ID 排序。排名 1–19 同时满足 ipSAE > 0.5；为补足 24 条，排名 20–24 依次放宽 ipSAE，最低为 0.4396。此排名体现本次结构筛选优先级。RMSD 和 PLIP 用作辅助证据；未在本轮新增阈值。

`selection_pool.csv` 记录全部 50 条的比较口径、分数及是否入选。`metrics.csv` 给出 24 条的全部汇总指标；“推荐排名”是本次排序，“组内排名”沿用早期 PyMOL 分组。源设计 ID 包含 hotspot 或残基组合、长度及重复编号。不同长度和重复编号代表不同设计尝试。

## 从序列到结构的证据

每个 `designs/<设计 ID>/` 目录独立对应一条序列。

- `rfd4_generated.cif` 为生成阶段输出。导出时逐条比对其 binder 聚合物序列、三聚体预测 D 链及无 MSA 单体预测 A 链，并校验单体输入序列和长度。24 条序列互不相同。
- `trimer/` 保存 AF3 三聚体与 binder 联合预测的最高排名模型、输入数据、各采样排名、summary 以及含完整 PAE 和原子 pLDDT 的 confidences JSON。A/B/C 是 TL1A 亚基，D 是 binder。`monomer/` 保存同一 binder 单独预测的对应文件；输入为单条链、种子 1，MSA 与模板均为空。两个目录内的 model.cif 均为各自任务的最高排名预测。
- `rosetta/` 保存实际评分输入 PDB、原生 scorefile 和运行日志。`PLIP.xml` 给出对三聚体结构中 D 链与受体链之间相互作用的 PLIP 3.0.1 分析。原始文件保留各阶段自己的链名及编号。
- `source_manifest.tsv` 提供每条设计的原始生成文件、三聚体预测路径及单体任务 ID。源路径以 TL1A 项目目录为根；复核所需的结构和评分数据均在本包内。`SHA256SUMS` 用于检验传输完整性，在解压目录运行 `shasum -a 256 -c SHA256SUMS`。

## 指标复核口径

ipTM 取三聚体复合物的 AF3 summary。binder 和 TL1A pLDDT 分别对 D 链和 A/B/C 的全部原子取平均。界面最小 ipSAE 分别计算 D→ABC、ABC→D，再取较小值。对每个方向按对齐残基取 PAE < 10 Å 的跨界面配对，令 n 为有效配对数，d₀ = max(1, 1.24 × (max(n,26) − 15)^(1/3) − 1.8)。对有效配对平均 1/(1+(PAE/d₀)²)，无配对的行计零，每个方向取最高行分数。入选 24 条的 ipSAE 已从完整 PAE 独立回算到表中精度。

单体–结合态 RMSD 使用单体 A 链与三聚体 D 链的全部对应 Cα 原子，按序列配对，以不含镜像的 Kabsch 最优刚体叠合计算，单位 Å。24 条 RMSD 已从归档坐标回算至表中精度。

Rosetta 采用官方 C++ InterfaceAnalyzer 2026.03（5e498f1409），参数见 `rosetta_protocol.flags`，执行记录对应的原始批处理脚本见 `rosetta_run.sh`。界面为 ABC_D，beta_nov16 打分；对结合和分离态的界面侧链都重打包，PackStat 过采样 100，种子 20261109。ΔG_sep 取原生 dG_separated 列（REU），ΔSASA 取 dSASA_int（Å²）。所有入选行均已核对原生 dG_separated。REU 为打分单位；实际结合自由能和亲和力需要实验测量。

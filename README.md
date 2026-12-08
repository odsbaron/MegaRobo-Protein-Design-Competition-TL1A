# 镁伽蛋白质设计比赛TL1A

设计方案见[人 TL1A minibinder 设计方案](docs/TL1A-minibinder-design.md)。

Poreva Open TL1A 挑战的 Top 24 候选复核资料。包内的序列、结构和评分来自计算设计与预测，结合亲和力、表达和阻断活性尚待实验测定。[赛题说明](https://porevaopen.megalaxylab.com/challenges/tl1a)

- [复核说明与筛选标准](TL1A_top24/README.md)
- [候选序列与推荐顺序（Excel）](TL1A_top24/sequence-template-en_top24.xlsx) · [FASTA](TL1A_top24/sequences.fasta)
- [候选指标](TL1A_top24/metrics.csv) · [筛选池](TL1A_top24/selection_pool.csv) · [结构与评分文件](TL1A_top24/designs/)

公开版替换了 Rosetta 评分脚本及日志中的内部安装路径，并更新了 [SHA256 校验表](TL1A_top24/SHA256SUMS)。校验时在 TL1A_top24 目录运行 shasum -a 256 -c SHA256SUMS。

## AlphaFold 3 输出

包内的 AlphaFold 3 预测输出受 AlphaFold 3 Output Terms of Use 约束，公开版保留原始预测输出及文件内的条款声明。[随包条款](TL1A_top24/AF3_TERMS_OF_USE.md) · [官方条款](https://github.com/google-deepmind/alphafold3/blob/main/OUTPUT_TERMS_OF_USE.md)

Abramson J. 等。*Accurate structure prediction of biomolecular interactions with AlphaFold 3*. Nature (2024)。[论文](https://doi.org/10.1038/s41586-024-07487-w)

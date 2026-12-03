This repository contains a script to carry out analysis of the RNA Stickleback dataset, resulting tables and figures, and a Quarto markdown report. 

Repository structure
```
hw2_numanoglu/
├── README.md              <- you are here
├── data/
│   ├── Stickle_RNAseq.tsv    <- 80 fish x 600 genes, raw counts
├── scripts/
│   ├── analyze_stickleback.R   <- R script needed to replicate all analysis and figures
├── results/
│   ├── dispersion_summary.tsv
│   ├── gene_of_interest_panel.png
│   ├── gene_of_interest_panel.svg
│   ├── goi_summary.tsv
│   ├── mean_variance_plot.png
│   ├── mean_variance_plot.svg
├── report.qmd    <- Quarto markdown report with information on analysis, results, and methods
├── report.html   <- Rendering of report
└── report_files/     <- files associated with Quarto markdown report
```
Requirements
- R 4.6.1 with 'tidyverse'
- Data is available at https://wcresko.github.io/BioE_Comp_Tools_Fa2026/Data_Folder/Stickle_RNAseq.tsv

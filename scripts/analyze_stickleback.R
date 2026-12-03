# Uploading libraries that will be used
library(tidyverse)

# Reading dataset in
stickle <- read_tsv("data/Stickle_RNAseq.tsv") |>
  rename(Geno_Micro = "Geno&Micro")
# Reshaping dataset to a long format
stickle_long <- stickle |>
  pivot_longer(starts_with("Gene"), names_to = "gene", values_to = "count")

# Computing the mean and variance of all genes and writing to a table
dispersion_summary <- stickle_long |>
  group_by(gene) |>
  summarize(mean_count = mean(count), var_count = var(count), .groups = "drop")
write_tsv(dispersion_summary, "results/dispersion_summary.tsv")

# Identifying four genes of interest: the two with the most variance and the two with the least
max_var <- dispersion_summary |>
  slice_max(order_by = var_count, n = 2)
min_var <- dispersion_summary |>  
  slice_min(order_by = var_count, n = 2)
# Putting all four genes of interest in a vector to use later
genes_of_interest <- c(max_var$gene, min_var$gene)

# Writing a summary table with mean, median, and sd of counts per genotype x microbiota group for the four genes
goi_summary <- stickle_long |>
  filter(gene %in% genes_of_interest) |>
  group_by(gene, Geno_Micro) |>
  summarise(
    mean_count = mean(count),
    median_count = median(count),
    sd_count = sd(count)
  )
# Saving to results
write_tsv(goi_summary, "results/goi_summary.tsv")

# Creating figures
# Making Figure 1 - a faceted violin-plus-points panel of four genes
stickle_long |>
  filter(gene %in% genes_of_interest) |>
  ggplot(aes(Genotype, count, fill = Microbiota)) +
  geom_violin(alpha = 0.4, position = position_dodge(0.8)) + 
  geom_point(aes(color = Microbiota), alpha = 0.6, size = 1.2,
    position = position_jitterdodge(jitter.width = 0.08, dodge.width = 0.8)) +
  scale_fill_viridis_d(end = 0.7) + scale_color_viridis_d(end = 0.7) + 
  facet_wrap(~ gene, scales = "free_y") + 
  labs(x = "Host genotype", 
    y = "Read count",
    title = "Stickleback Gut RNA-Seq for Genes of Interest",
    subtitle = "Each point is one fish, violins show full distribution") + 
  theme_minimal(base_size = 14) + theme(legend.position = "top")
# Saving Figure 1 as both an SVG and 300-dpi PNG
ggsave("results/gene_of_interest_panel.svg", width = 8, height = 6)
ggsave("results/gene_of_interest_panel.png", dpi = 300, width = 8, height = 6)
# Making Figure 2 - a mean-variance plot of all 600 genes, on log scales, with the variance = mean line
ggplot(dispersion_summary, aes(x = mean_count, y = var_count)) + 
  geom_point(alpha = 0.6) + 
  geom_abline(intercept = 0, slope = 1) + 
  scale_x_log10() + scale_y_log10() + 
  labs(x = "Mean (log10)",
    y = "Variance (log10",
    title = "Stickleback Gut RNA-Seq Mean-Variance Relationship",
    subtitle = "Line indicating variance = mean")
# Saving Figure 2 as both an SVG and 300-dpi PNG
ggsave("results/mean_variance_plot.svg", width = 8, height = 6)
ggsave("results/mean_variance_plot.png", dpi = 300, width = 8, height = 6)
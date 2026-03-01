library(DESeq2)

counts <- read.table(
"../results/counts/gene_counts.txt",
header=TRUE,
row.names=1
)

counts <- counts[ ,6:ncol(counts)]

metadata <- read.csv(
"../metadata/metadata.csv",
row.names=1
)

dds <- DESeqDataSetFromMatrix(
countData = counts,
colData = metadata,
design = ~ condition
)

dds <- DESeq(dds)

res <- results(dds)

write.csv(
as.data.frame(res),
"../results/deseq2_results.csv"
)
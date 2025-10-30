#!/bin/bash -l
#SBATCH -A naiss2024-22-974
#SBATCH -p core -n 1
#SBATCH -t 10:00:00
#SBATCH -J fmer_gr
#SBATCH --error /proj/naiss2023-23-55/bin/sphI_merging_failed_individuals_to_groups.err
#SBATCH --output /proj/naiss2023-23-55/bin/sphI_merging_failed_individuals_to_groups.out
#SBATCH --mail-type=FAIL,BEGIN
#SBATCH --mail-user=violeta.deancaprado@ebc.uu.se

module load bioinfo-tools
module load samtools/1.14

cd /proj/naiss2023-23-55/5mC/sph1_5mC/fail_reads/OHMX20220015

samtools merge -o - barcode01.sorted.implicit.bam barcode10.sorted.implicit.bam barcode11.sorted.implicit.bam barcode12.sorted.implicit.bam barcode18.sorted.implicit.bam barcode20.sorted.implicit.bam barcode28.sorted.implicit.bam | samtools sort -o control_male_merged_sorted_implicit.bam -O bam
samtools merge -o - barcode05.sorted.implicit.bam barcode06.sorted.implicit.bam barcode15.sorted.implicit.bam barcode16.sorted.implicit.bam barcode22.sorted.implicit.bam barcode23.sorted.implicit.bam barcode27.sorted.implicit.bam | samtools sort -o control_female_merged_sorted_implicit.bam -O bam
samtools merge -o - barcode03.sorted.implicit.bam barcode09.sorted.implicit.bam barcode17.sorted.implicit.bam barcode24.sorted.implicit.bam barcode25.sorted.implicit.bam barcode29.sorted.implicit.bam barcode30.sorted.implicit.bam | samtools sort -o hypoxia_male_merged_sorted_implicit.bam -O bam
samtools merge -o - barcode04.sorted.implicit.bam barcode07.sorted.implicit.bam barcode13.sorted.implicit.bam barcode14.sorted.implicit.bam barcode19.sorted.implicit.bam barcode21.sorted.implicit.bam barcode26.sorted.implicit.bam | samtools sort -o hypoxia_female_merged_sorted_implicit.bam -O bam
samtools merge -o - barcode33.sorted.implicit.bam barcode38.sorted.implicit.bam barcode40.sorted.implicit.bam barcode41.sorted.implicit.bam barcode51.sorted.implicit.bam barcode52.sorted.implicit.bam barcode56.sorted.implicit.bam | samtools sort -o hypothermia_male_merged_sorted_implicit.bam -O bam
samtools merge -o - barcode32.sorted.implicit.bam barcode34.sorted.implicit.bam barcode35.sorted.implicit.bam barcode48.sorted.implicit.bam barcode50.sorted.implicit.bam barcode53.sorted.implicit.bam | samtools sort -o hypothermia_female_merged_sorted_implicit.bam -O bam
samtools merge -o - barcode39.sorted.implicit.bam barcode42.sorted.implicit.bam barcode43.sorted.implicit.bam barcode44.sorted.implicit.bam barcode45.sorted.implicit.bam barcode55.sorted.implicit.bam | samtools sort -o double_male_merged_sorted_implicit.bam -O bam
samtools merge -o - barcode36.sorted.implicit.bam barcode37.sorted.implicit.bam barcode46.sorted.implicit.bam barcode47.sorted.implicit.bam barcode49.sorted.implicit.bam barcode54.sorted.implicit.bam barcode57.sorted.implicit.bam| samtools sort -o double_female_merged_sorted_implicit.bam -O bam
samtools merge -o - barcode59.sorted.implicit.bam barcode58.sorted.implicit.bam | samtools sort -o full_merged_sorted_implicit.bam -O bam

for i in $(ls /proj/naiss2023-23-55/5mC/sph1_5mC/fail_reads/OHMX20220015/*_merged_sorted_implicit.bam);
do
	samtools index $i
done

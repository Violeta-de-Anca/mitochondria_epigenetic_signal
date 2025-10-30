#!/bin/bash -l
#SBATCH -A naiss2024-22-974
#SBATCH -p core -n 1
#SBATCH -t 10:00:00
#SBATCH -J fmer_gr
#SBATCH --error /proj/naiss2023-23-55/bin/sphI_merging_only_pass_pass_ind_to_groups.err
#SBATCH --output /proj/naiss2023-23-55/bin/sphI_merging_only_pass_pass_ind_to_groups.out
#SBATCH --mail-type=FAIL,BEGIN
#SBATCH --mail-user=violeta.deancaprado@ebc.uu.se

module load bioinfo-tools
module load samtools/1.14
module load modkit

cd /proj/naiss2023-23-55/5mC/sph1_5mC/pass_reads/OHMX20220015/

#samtools merge -o - barcode01.pass.bam barcode10.pass.bam barcode11.pass.bam barcode12.pass.bam barcode18.pass.bam barcode20.pass.bam barcode28.pass.bam | samtools sort -o control_male_merged_pass.bam -O bam
#samtools merge -o - barcode05.pass.bam barcode06.pass.bam barcode15.pass.bam barcode16.pass.bam barcode22.pass.bam barcode23.pass.bam barcode27.pass.bam | samtools sort -o control_female_merged_pass.bam -O bam
#samtools merge -o - barcode03.pass.bam barcode09.pass.bam barcode17.pass.bam barcode24.pass.bam barcode25.pass.bam barcode29.pass.bam barcode30.pass.bam | samtools sort -o hypoxia_male_merged_pass.bam -O bam
#samtools merge -o - barcode04.pass.bam barcode07.pass.bam barcode13.pass.bam barcode14.pass.bam barcode19.pass.bam barcode21.pass.bam barcode26.pass.bam | samtools sort -o hypoxia_female_merged_pass.bam -O bam
#samtools merge -o - barcode33.pass.bam barcode38.pass.bam barcode40.pass.bam barcode41.pass.bam barcode51.pass.bam barcode52.pass.bam barcode56.pass.bam | samtools sort -o hypothermia_male_merged_pass.bam -O bam
#samtools merge -o - barcode32.pass.bam barcode34.pass.bam barcode35.pass.bam barcode48.pass.bam barcode50.pass.bam barcode53.pass.bam | samtools sort -o hypothermia_female_merged_pass.bam -O bam
#samtools merge -o - barcode39.pass.bam barcode42.pass.bam barcode43.pass.bam barcode44.pass.bam barcode45.pass.bam barcode55.pass.bam | samtools sort -o double_male_merged_pass.bam -O bam
#samtools merge -o - barcode36.pass.bam barcode37.pass.bam barcode46.pass.bam barcode47.pass.bam barcode49.pass.bam barcode54.pass.bam barcode57.pass.bam| samtools sort -o double_female_merged_pass.bam -O bam
#samtools merge -o - barcode59.pass.bam barcode58.pass.bam | samtools sort -o full_merged_pass.bam -O bam

for i in $(ls /proj/naiss2023-23-55/5mC/sph1_5mC/pass_reads/OHMX20220015/*_merged_pass.bam);
do
	b=${i##*/}
        c=${i%_merged_pass.bam}
	samtools sort $i
	samtools index $i
	/proj/naiss2023-23-55/bin/dist_modkit_v0.4.1_cec0a0b/modkit update-tags --mode implicit $i $c_passed.sorted.implicit.bam
done

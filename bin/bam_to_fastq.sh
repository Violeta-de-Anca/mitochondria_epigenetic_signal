#!/bin/bash -l
#SBATCH -A uppmax2025-2-222
#SBATCH -p core -n 1
#SBATCH -t 1-00:00:00
#SBATCH -J bam_merging
#SBATCH --error /proj/naiss2023-23-55/bin/conversion_bam_to_fastq_sph1_5mC_passed.err
#SBATCH --output /proj/naiss2023-23-55/bin/conversion_bam_to_fastq_sph1_5mC_passed.out
#SBATCH --mail-type=FAIL,BEGIN
#SBATCH --mail-user=violeta.deancaprado@ebc.uu.se

module load bioinfo-tools
module load samtools/1.14
module load modkit

#I am converting the passed files of the methylation basecalling for only 5mC that passed the basecalling: /proj/naiss2023-23-55/5mC/sph1_5mC/pass_reads/OHMX20220015/

input_folder=/proj/naiss2023-23-55/5mC/sph1_5mC/pass_reads/OHMX20220015
output_folder=/proj/naiss2023-23-55/5mC/fastq_files

mkdir -p $output_folder

for i in $input_folder/barcode*.pass.bam; do
	a=${i##*/}
	b=${a%.pass.bam}
	samtools bam2fq $i > $output_folder/${b}_sph1_passed.fastq
done

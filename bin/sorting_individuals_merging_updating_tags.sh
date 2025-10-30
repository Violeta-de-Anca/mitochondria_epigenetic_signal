#!/bin/bash
#SBATCH -A naiss2023-22-848
#SBATCH -p core -n 1
#SBATCH -t 10:00:00
#SBATCH -J updating
#SBATCH --error /proj/naiss2023-23-55/bin/sphI_sorting_updating_tags_indexing_individuals.err
#SBATCH --output /proj/naiss2023-23-55/bin/sphI_sorting_updating_tags_indexing_individuals.out
#SBATCH --mail-type=FAIL,BEGIN
#SBATCH --mail-user=violeta.deancaprado@ebc.uu.se

module load bioinfo-tools
module load samtools/1.14
module load modkit

cd /proj/naiss2023-23-55/5mC/sph1_basecalling/OHMX20220015
for i in $(cat /proj/naiss2023-23-55/5mC/sph1_basecalling/OHMX20220015/bam.list.txt);
do
        b=${i##*/}
        c=${b%.bam}
        samtools sort -o $c.sorted.bam $i
	modkit update-tags --mode implicit $c.sorted.bam $c.sorted.implicit.bam
        samtools index $c.sorted.implicit.bam
done

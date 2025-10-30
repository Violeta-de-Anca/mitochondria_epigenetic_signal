#!/bin/bash -l
#SBATCH -A naiss2023-22-848
#SBATCH -p core -n 1
#SBATCH -t 10:00:00
#SBATCH -J bam_merging
#SBATCH --error /proj/naiss2023-23-55/bin/sphI_merging_individuals.err
#SBATCH --output /proj/naiss2023-23-55/bin/sphI_merging_individuals.out
#SBATCH --mail-type=FAIL,BEGIN
#SBATCH --mail-user=violeta.deancaprado@ebc.uu.se

module load bioinfo-tools
module load samtools/1.14

for i in $(cat /proj/naiss2023-23-55/5mC/sph1_basecalling/OHMX20220015/barcode.list);
do
        b=${i##*/}
        c=${i%/*}
        samtools merge $c/$b.bam $i/no_sample/20230220_1532_X1_FAW45780_7fb25cdd/bam_pass/*bam
done

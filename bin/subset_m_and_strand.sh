#!/bin/bash -l
#SBATCH -A naiss2023-22-848
#SBATCH -p core -n 1
#SBATCH -t 10:00:00
#SBATCH -J subset
#SBATCH --error /proj/naiss2023-23-55/bin/sphI_subset_positive_strand_5mC.err
#SBATCH --output /proj/naiss2023-23-55/bin/sphI_subset_positive_strand_5mC.out
#SBATCH --mail-type=FAIL,BEGIN
#SBATCH --mail-user=violeta.deancaprado@ebc.uu.se

module load bioinfo-tools
module load samtools/1.14
module load modkit

input_folder=/proj/naiss2023-23-55/5mC/sph1_basecalling/bed_files

#subset the 5mC modification
file_list=($input_folder/*_merged.0.8.threshold.bed)
for i in "${file_list[@]}";do
        name=${i##*/}
        x=${name%_merged.0.8.threshold.bed}
        grep 'm' $i > $input_folder/$x.5mC.0.8.bed
done


file_list=($input_folder/*.5mC.0.8.bed)
for i in "${file_list[@]}";do
        name=${i##*/}
        x=${name%.5mC.0.8.bed}
        grep '+' $i > $input_folder/$x.positive.5mC.0.8.bed
	grep '-' $i > $input_folder/$x.negative.5mC.0.8.bed
done

#grep 'm' full.0.8.threshold.bed > full.5mC.0.8.bed
#grep '+' full.5mC.0.8.bed > full.positive.5mC.0.8.bed
#grep '-' full.5mC.0.8.bed > full.negative.5mC.0.8.bed

#grep 'h' full.0.8.threshold.bed > full.hmC.0.8.bed
#grep '+' full.hmC.0.8.bed > full.positive.hmC.0.8.bed
#grep '-' full.hmC.0.8.bed > full.negative.hmC.0.8.bed

#subset the hmC modification
file_list=($input_folder/*_merged.0.8.threshold.bed)
for i in "${file_list[@]}";do
        name=${i##*/}
        x=${name%_merged.0.8.threshold.bed}
        grep 'h' $i > $input_folder/$x.hmC.0.8.bed
done


file_list=($input_folder/*.hmC.0.8.bed)
for i in "${file_list[@]}";do
       name=${i##*/}
       x=${name%.hmC.0.8.bed}
       grep '+' $i > $input_folder/$x.positive.hmC.0.8.bed
       grep '-' $i > $input_folder/$x.negative.hmC.0.8.bed
done

_0.8_threshold.bed

#Now do the nucleotides
file_list=($input_folder/*_0.8_threshold.bed)
for i in "${file_list[@]}";do
	name=${i##*/};
	x=${name%_0.8_threshold.bed}
	echo $i $x
	grep 'h' $i > $input_folder/${x}.hmC.0.8.bed
	grep 'm' ${i} > $input_folder/${x}.5mC.0.8.bed
done

#use the above code to separate from positive and negative strands

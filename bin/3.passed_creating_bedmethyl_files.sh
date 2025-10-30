#!/bin/bash -l
#SBATCH -A naiss2024-22-974
#SBATCH -p core -n 1
#SBATCH -t 10:00:00
#SBATCH -J bed_files
#SBATCH --error /proj/naiss2023-23-55/bin/sphI_passed_bed_files_0.8_groups.err
#SBATCH --output /proj/naiss2023-23-55/bin/sphI_passed_bed_files_0.8_groups.out
#SBATCH --mail-type=FAIL,BEGIN
#SBATCH --mail-user=violeta.deancaprado@ebc.uu.se

module load bioinfo-tools
module load samtools/1.14
module load modkit

#file_list=(/proj/naiss2023-23-55/5mC/sph1_basecalling/OHMX20220015/bar*.sorted.implicit.bam)
#for i in "${file_list[@]}";do
#	name=${i##*/}
#	x=${name%.sorted.implicit.bam}
#	modkit pileup --log-filepath /proj/naiss2023-23-55/5mC/sph1_basecalling/bed_files/pileup.individual_auto -f 1 --motif C 0 --ref /home/viole/guppy/galgal6_cut_site_sph1.fa --filter-threshold 0.8 $i /proj/naiss2023-23-55/5mC/sph1_basecalling/bed_files/$x.0.8.threshold.bed
#done

#file_list=(/proj/naiss2023-23-55/5mC/sph1_basecalling/OHMX20220015/*male*.bam)
#for i in "${file_list[@]}";do
#        name=${i##*/}
#        x=${name%_sorted_implicit.bam}
#        modkit pileup --log-filepath /proj/naiss2023-23-55/5mC/sph1_basecalling/bed_files/pileup.individual_auto -f 1 --motif C 0 --ref /home/viole/guppy/galgal6_cut_site_sph1.fa --filter-threshold 0.8 $i /proj/naiss2023-23-55/5mC/sph1_basecalling/bed_files/$x.0.8.threshold.bed
#done

#modkit pileup --log-filepath /proj/naiss2023-23-55/5mC/sph1_basecalling/bed_files/pileup.full -f 1 --motif C 0 --ref /home/viole/guppy/galgal6_cut_site_sph1.fa --filter-threshold 0.8 /proj/naiss2023-23-55/5mC/sph1_basecalling/OHMX20220015/full_merged_sorted_implicit.bam /proj/naiss2023-23-55/5mC/sph1_basecalling/bed_files/full.0.8.threshold.bed

#Now for every motif
#for suffix in CA CC CG CT; do
#	find "/proj/naiss2023-23-55/5mC/sph1_basecalling/OHMX20220015" -type f -name "*male*implicit.bam" | while IFS= read -r file; do
#		name=${file##*/};
#		x=${name%_merged_sorted_implicit.bam}
#		modkit pileup --log-filepath /proj/naiss2023-23-55/5mC/sph1_basecalling/bed_files/dinucleotides_bedmthyl_files -f 1 --motif ${suffix} 0 --ref /home/viole/guppy/galgal6_cut_site_sph1.fa --filter-threshold 0.8 ${file} /proj/naiss2023-23-55/5mC/sph1_basecalling/bed_files/${x}_${suffix}_0.8_threshold.bed
#	done;
#done;

dir=/proj/naiss2023-23-55/5mC/sph1_5mC/pass_reads
cd $dir
file_list=($dir/OHMX20220015/*merged_sorted_implicit.bam)
for i in "${file_list[@]}";do
	name=${i##*/};
        x=${name%_merged_sorted_implicit.bam}
	samtools index $i
        modkit pileup --log-filepath $dir/passed_5mC_bedmthyl_files --cpg --ref /proj/naiss2023-23-55/reference_files/galgal6_cut_site_sph1.fa --filter-threshold 0.8 $i ./bed_files/${x}_CG_0.8_threshold.bed
done

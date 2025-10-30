#!/bin/bash -l
#SBATCH -A naiss2024-22-974
#SBATCH -p core -n 1
#SBATCH -t 1-00:00:00
#SBATCH -J bam_merging
#SBATCH --error /proj/naiss2023-23-55/bin/sphI_merging_individuals_failed.err
#SBATCH --output /proj/naiss2023-23-55/bin/sphI_merging_individualss_failed.out
#SBATCH --mail-type=FAIL,BEGIN
#SBATCH --mail-user=violeta.deancaprado@ebc.uu.se

module load bioinfo-tools
module load samtools/1.14
module load modkit


dir=/proj/naiss2023-23-55/5mC/sph1_5mC/fail_reads/OHMX20220015

#ls -d /proj/naiss2023-23-55/5mC/sph1_5mC/fail_reads/OHMX20220015/* > barcode.list

#for i in $(cat $dir/barcode.list);
#do
#        b=${i##*/}
#        c=${i%/*}
#        samtools merge $c/$b.pass.bam $i/no_sample/20230220_1532_X1_FAW45780_7fb25cdd/bam_pass/*bam
#	samtools merge $c/$b.failed.bam $i/no_sample/20230220_1532_X1_FAW45780_7fb25cdd/bam_fail/*bam
#	samtools merge $c/$b.bam $c/$b.pass.bam $c/$b.failed.bam
#	samtools sort -o $c/$b.sorted.bam $c/$b.bam
#	modkit update-tags --mode implicit $c/$b.sorted.bam $c/$b.sorted.implicit.bam
#	samtools index $c/$b.sorted.implicit.bam
#done

#if there is only failed reads
cd $dir
for i in "barcode20" "barcode21" "barcode22" "barcode38" "barcode35" "barcode36" "barcode39" "barcode43" "barcode48" "barcode54" "barcode55" "barcode58" "barcode59";
do
        b=${i##*/}
        c=${i%/*}
        #samtools merge $dir/$b.pass.bam $dir/$i/no_sample/20230220_1532_X1_FAW45780_7fb25cdd/bam_pass/*bam
        #samtools merge $c/$b.failed.bam $i/no_sample/20230220_1532_X1_FAW45780_7fb25cdd/bam_fail/*bam
        #samtools merge $dir/$b.bam $dir/$b.pass.bam $c/$b.failed.bam
        samtools sort -o $dir/$i.sorted.bam $dir/$i.failed.bam
        modkit update-tags --mode implicit $dir/$i.sorted.bam $dir/$i.sorted.implicit.bam
        samtools index $dir/$i.sorted.implicit.bam
done

#!/bin/bash -l
#SBATCH -A naiss2024-22-316
##SBATCH -p node -C mem256GB
#SBATCH -p core -n 1
#SBATCH -t 1:00:00
#SBATCH -J sph1
#SBATCH --error /proj/naiss2023-23-55/bin/basecaller_sph1.err
#SBATCH --output /proj/naiss2023-23-55/bin/basecaller_sph1.out
#SBATCH --mail-type=FAIL,BEGIN
#SBATCH --mail-user=violeta.deancaprado@ebc.uu.se

/home/viole/guppy/bin/guppy_basecaller -i /proj/naiss2023-23-55/samples/raw/fast5/fast5_pass/. -s /proj/naiss2023-23-55/sph1_basecalling/. --barcode_nested_output_folder -c /home/viole/guppy/res_dna_r941_min_modbases_5mC_5hmC_v001.cfg --index --barcode_kits MY-CUSTOM-BARCODES -a /home/viole/guppy/galgal6_cut_site_sph1.fa --bam_out


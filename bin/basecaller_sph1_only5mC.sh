#!/bin/bash -l
#SBATCH -A naiss2024-22-316
##SBATCH -p node -C mem256GB
#SBATCH -p node -n 1
#SBATCH -t 10-00:00:00
#SBATCH -J 5mC_pass
#SBATCH --error /proj/naiss2023-23-55/bin/basecaller_only5mC_sph1_pass1.err
#SBATCH --output /proj/naiss2023-23-55/bin/basecaller_only5mC_sph1_pass1.out
#SBATCH --mail-type=FAIL,BEGIN
#SBATCH --mail-user=violeta.deancaprado@ebc.uu.se

#pass reads
/home/viole/guppy/bin/guppy_basecaller --resume -i /proj/naiss2023-23-55/samples/raw/fast5/fast5_pass/. -s /proj/naiss2023-23-55/5mC/sph1_5mC/. --barcode_nested_output_folder -c /home/viole/guppy/data/dna_r9.4.1_e8.1_modbases_5mc_cg_hac.cfg --index --barcode_kits MY-CUSTOM-BARCODES -a /home/viole/guppy/galgal6_cut_site_sph1.fa --bam_out



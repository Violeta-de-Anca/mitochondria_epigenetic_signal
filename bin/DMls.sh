#!/bin/bash -l
#SBATCH -A naiss2023-22-848
#SBATCH -p core -n 1
#SBATCH -t 10:00:00
#SBATCH -J DMLs
#SBATCH --error /proj/naiss2023-23-55/bin/sphI_DMLs_5mC.err
#SBATCH --output /proj/naiss2023-23-55/bin/sphI_DMLs_5mC.out
#SBATCH --mail-type=FAIL,BEGIN
#SBATCH --mail-user=violeta.deancaprado@ebc.uu.se

module load bioinfo-tools
module load samtools/1.14
module load modkit

input_folder=/proj/naiss2023-23-55/5mC/sph1_basecalling/bed_files
output_folder=/proj/naiss2023-23-55/5mC/sph1_basecalling/DML
ref=/proj/naiss2023-23-55/reference_files

#file_list=($input_folder/*.5mC.0.8.bed)
#for i in "${file_list[@]}";do
#	bgzip -k ${i}
#	tabix -p bed ${i}.gz
#done

modkit dmr multi --sample $input_folder/control_male.positive.5mC.0.8.bed.gz control_male \
	--sample $input_folder/full.positive.5mC.0.8.bed.gz full \
	--sample $input_folder/control_female.positive.5mC.0.8.bed.gz control_female\
	--sample $input_folder/double_female.positive.5mC.0.8.bed.gz double_female\
	--sample $input_folder/double_male.positive.5mC.0.8.bed.gz double_male\
	--sample $input_folder/hypothermia_female.positive.5mC.0.8.bed.gz hypothermia_female\
	--sample $input_folder/hypothermia_male.positive.5mC.0.8.bed.gz hypothermia_male\
	--sample $input_folder/hypoxia_female.positive.5mC.0.8.bed.gz hypoxia_female\
	--sample $input_folder/hypoxia_male.positive.5mC.0.8.bed.gz hypoxia_male\
	--log-filepath /proj/naiss2023-23-55/bin/log_sphI_0.8_DMLs -m C --regions-bed $ref/sphI_mitochondrial_genes_coordinates.bed --out-dir $output_folder/. --ref /home/viole/guppy/galgal6_cut_site_sph1.fa

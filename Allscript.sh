#!/bin/bash

#======================================================
#
# Job script for running OpenFOAM on multiple cores (shared)
#
#======================================================

#======================================================
# Propogate environment variables to the compute node
#SBATCH --export=ALL
#
# Run in the standard partition (queue)
#SBATCH --partition=teaching
#
# Specify project account
#SBATCH --account=teaching
#
# No. of tasks required (max of 80), cores might be spread across various nodes 
#SBATCH --ntasks=20 --nodes=1

# Request memory (ADDED THIS LINE)
#SBATCH --mem=180G
#
# Specify (hard) runtime (HH:MM:SS)
#SBATCH --time=48:00:00
#
# Job name
#SBATCH --job-name=new_car_slice_komegaSST_1
#
# Output file
#SBATCH --output=slurm-%j.out
#======================================================

module purge

# choose which version to load 
#module load openfoam/gcc-4.8.5/v2012 

# module load openmpi/gcc-14.2.1/4.1.8

module load openfoam/gcc-14.2.1/v2506

# ------
# export OMPI_MCA_pml=ob1
# export OMPI_MCA_btl=self,tcp
# export OMPI_MCA_mtl=^uct
# ------

#=========================================================
# Prologue script to record job details
# Do not change the line below
#=========================================================
/opt/software/scripts/job_prologue.sh 
#----------------------------------------------------------

rm -rf constant/polyMesh
rm -rf processor*
rm -rf dynamicCode
rm -rf [1-9]*
rm -rf postProcessing
rm -rf log_Allscript
rm -rf slurm*
rm -rf *.foam

blockMesh >> log_Allscript 2>&1
decomposePar >> log_Allscript 2>&1
mpirun -np $SLURM_NTASKS snappyHexMesh -parallel -overwrite >> log_Allscript 2>&1 || exit 1
mpirun -np $SLURM_NTASKS checkMesh -parallel >> log_Allscript 2>&1 || exit 1
reconstructParMesh -constant >> log_Allscript 2>&1 || exit 1 # MUST BE WITH -CONSTANT
rm -rf processor*
touch mesh.foam

decomposePar >> log_Allscript 2>&1 || exit 1
mpirun -np $SLURM_NTASKS simpleFoam -parallel >> log_Allscript 2>&1 || exit 1
reconstructPar >> log_Allscript 2>&1 || exit 1
touch new_car_slice_komegaSST_1_9000_iterations.foam

#=========================================================
# Epilogue script to record job endtime and runtime
# Do not change the line below
#=========================================================
/opt/software/scripts/job_epilogue.sh 
#----------------------------------------------------------

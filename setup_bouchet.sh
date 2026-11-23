#!/bin/bash
module load GMP/6.3.0-GCCcore-13.3.0
module load ROOT

export FASTJETDIR=/nfs/roberts/project/pi_hlc7/shared/software/fastjet-install
export PATH=${FASTJETDIR}/bin:${PATH}
export DYLD_LIBRARY_PATH=${FASTJETDIR}/lib:${DYLD_LIBRARY_PATH}
export FASTJET_LIB_OPT="-L/nfs/roberts/project/pi_hlc7/shared/software/fastjet-install/lib -WL,-rpath,/nfs/roberts/project/pi_hlc7/shared/software/fastjet-install -lfastjet"

export STARPICOPATH=/nfs/roberts/home/ys668/software/TStarJetPicoReader/install
export STARPICO_INCDIR=${STARPICOPATH}/include/TStarJetPico
export STARPICO_LIBDIR=${STARPICOPATH}/lib
export GMP_LIBS="-lgmp"

export LD_LIBRARY_PATH=/lib/:${STARPICOPATH}/lib:$EBROOTGCC/lib64:$EBROOTTBB/lib:$EBROOTGMP/lib:${FASTJETDIR}/lib:$LD_LIBRARY_PATH
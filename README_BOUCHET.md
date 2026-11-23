# Run analysis with TStarJetPico on Bouchet

## Install TStarJetPicoReader
```
source ~/tests/fastjet_isaac/setup.sh

cd ~/software
git clone https://github.com/wsu-yale-rhig/TStarJetPicoReader.git
cd TStarJetPicoReader
mkdir build
cd build

module load CMake
module load ROOT
make -j4
cmake .. -DCMAKE_INSTALL_PREFIX=$HOME/software/TStarJetPicoReader/install
make install
```
After `git clone`, add `#include "TString.h"` to `TStarJetVectorJet.cxx`.

## Compile analysis code
```
cd ~/analysis/rc/pp/charge_correlator
source setup_bouchet.sh
make
```
See also [Makefile](https://github.com/y-song/charge_correlator/blob/main/Makefile) for compatible path setting.

## Run analysis code
```
./bin/RunppTestAna -i /nfs/roberts/pi/pi_lbh35/youqi/Run12_data/sum0.root -intype pico -c JetTree -trig ppJP2 -o /nfs/roberts/scratch/pi_hlc7/ys668/out0.root -N -1 -pj 15 2000 -mj 0 -pc 0.2 30 -lja antikt -ec 1 -R 0.4 -geantnum 0 -hadcorr 1 -towunc 0 -fakeeff 1
```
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
# Added #include "TString.h" to TStarJetVectorJet.cxx
make -j4
cmake .. -DCMAKE_INSTALL_PREFIX=$HOME/software/TStarJetPicoReader/install
make install
```

## Compile analysis code
```
cd ~/analysis/rc/pp/charge_correlator
source setup_bouchet.sh
make
```
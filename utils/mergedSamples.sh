#!/bin/bash

regions=(
    "tWZOFSR"
    "tWZSFSR"
    "tWZLooseSR"
    "ttZCR"
    "ZZbCR"
)
samples=(
    "Data" 
    "tWZ_DR1"
    "tWZ_DR2"
    "ttZ_Sherpa"
    "ttZ_aMCPy8EG"
    "ZZ_Sherpa"
    "WZ_Sherpa"
    "VVV_Sherpa"
    "tZq_aMCPy8EG"
    "ttGamma_MadPy8EG"
    "tt_PhPy8EG"
    "ttH_PhPy8EG"
    "ttW_Sherpa"
    "ttWW_MadPy8EG"
    "ttt_MGPy8EG"
    "tttt_aMCPy8EG"
    "VH_PhPy8EG"
    "tW_PhPy8EG"
    "VGamma_Sherpa"
    "V_Sherpa"
)

for region in "${regions[@]}"; do
    cd /eos/user/k/kebarend/tWZ/TRexFitter/Samples/FourLeptonChannel/$region/ || continue
    rm -rf *.root

    for sample in "${samples[@]}"; do
        input="/eos/atlas/atlascerngroupdisk/phys-top/topplusx/ANA-TOPQ-2025-04/ntuples_FastFrames/FourLeptonChannel/*/${region}/${sample}_*.root"
        output="${sample}.root"
        hadd -f "$output" $input
    done
done

cd /eos/user/k/kebarend/tWZ/TRexFitter/
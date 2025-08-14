import os
import ROOT
import time

base_dir = "/eos/atlas/atlascerngroupdisk/phys-top/topplusx/ANA-TOPQ-2025-04/ntuples_FastFrames/FourLeptonChannel/"

for root, dirs, files in os.walk(base_dir):
    for file in files:
        if file.endswith(".root"):
            file_path = os.path.join(root, file)
            print(f"Checking {file_path}")
            f = ROOT.TFile.Open(file_path, "READ")
            if not f or f.IsZombie():
                print(f"Could not open {file_path}, skipping.")
                continue
            has_reco = f.GetListOfKeys().Contains("reco")
            is_empty = False
            if has_reco:
                reco_tree = f.Get("reco")
                if not reco_tree or reco_tree.GetEntries() == 0:
                    is_empty = True
            f.Close()
            time.sleep(0.1)
            if not has_reco:
                print(f"Deleting {file_path} (no 'reco' TTree found)")
                os.remove(file_path)
            elif is_empty:
                print(f"Deleting {file_path} ('reco' TTree is empty)")
                os.remove(file_path)
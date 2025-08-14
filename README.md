# TRexFitter for tWZ discrovery

If this is the first time you are running this code, please run:

```bash
source utils/initialSetup.sh
```

If this is a new session and already ran the initial setup, please run:

```bash
source utils/setup.sh
```

Once the environment is setup and once the FastFrames ntuples are available, please run the following command. This will check the FastFrames ntuples and if any of them have no "reco" TTrees (in other words have no events that passed the selection), it will remove those files and then merge the samples together, which is then used by the TRexFitter config.

```bash
source utils/curateFFOutputs.sh
```

Once the data has been prepared, please run the following in order. The first command prepares the data and then the second command draws, fits and plots the results.

```bash
trex-fitter nw configs/tWZ4LConfig.trf
```

```bash
trex-fitter fdp configs/tWZ4LConfig.trf
```
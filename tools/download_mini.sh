#!/bin/bash

# Use HuggingFace mirror site for faster download in China
export HF_ENDPOINT=https://hf-mirror.com

# Check if huggingface-hub is installed
if ! python -m pip show huggingface-hub > /dev/null 2>&1; then
  echo "huggingface-hub is not installed. Installing now..."
  python -m pip install huggingface-hub
else
  echo "huggingface-hub is already installed."
fi

mkdir -p Bench2Drive-mini

python -c "
from huggingface_hub import hf_hub_download

files = [
    'HardBreakRoute_Town01_Route30_Weather3.tar.gz',
    'DynamicObjectCrossing_Town02_Route13_Weather6.tar.gz',
    'Accident_Town03_Route156_Weather0.tar.gz',
    'YieldToEmergencyVehicle_Town04_Route165_Weather7.tar.gz',
    'ConstructionObstacle_Town05_Route68_Weather8.tar.gz',
    'ParkedObstacle_Town10HD_Route371_Weather7.tar.gz',
    'ControlLoss_Town11_Route401_Weather11.tar.gz',
    'AccidentTwoWays_Town12_Route1444_Weather0.tar.gz',
    'OppositeVehicleTakingPriority_Town13_Route600_Weather2.tar.gz',
    'VehicleTurningRoute_Town15_Route443_Weather1.tar.gz',
]

for f in files:
    print(f'Downloading {f}...')
    hf_hub_download(
        repo_id='rethinklab/Bench2Drive',
        filename=f,
        repo_type='dataset',
        local_dir='Bench2Drive-mini',
        local_dir_use_symlinks=False,
    )
    print(f'{f} done')
"

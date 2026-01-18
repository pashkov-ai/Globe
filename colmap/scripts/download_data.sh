#!/bin/bash

# Download the NeRF Lego dataset
# URL: http://cseweb.ucsd.edu/~viscomp/projects/LF/papers/ECCV20/nerf/nerf_synthetic.zip
# However, that's a large file. We only need the lego part.

DATA_DIR="data"
LEGO_URL="https://people.eecs.berkeley.edu/~bmild/nerf/nerf_synthetic.zip"

if [ ! -d "$DATA_DIR/lego" ]; then
    echo "Downloading Lego dataset..."
    wget -O nerf_synthetic.zip $LEGO_URL
    unzip -q nerf_synthetic.zip "nerf_synthetic/lego/*"
    mv nerf_synthetic/lego $DATA_DIR/
    rm -rf nerf_synthetic
    rm nerf_synthetic.zip
    echo "Lego dataset downloaded to $DATA_DIR/lego"
else
    echo "Lego dataset already exists in $DATA_DIR/lego"
fi

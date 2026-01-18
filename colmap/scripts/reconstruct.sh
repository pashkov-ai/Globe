#!/bin/bash

# This script runs the COLMAP reconstruction process inside the container.
# It assumes images are in /workspace/data/lego/train (or similar)

PROJECT_PATH="/workspace/output"
IMAGE_PATH="/workspace/data/lego"
DATABASE_PATH="$PROJECT_PATH/database.db"
SPARSE_PATH="$PROJECT_PATH/sparse"

mkdir -p $PROJECT_PATH
mkdir -p $SPARSE_PATH

echo "1. Feature extraction"
colmap feature_extractor \
    --database_path $DATABASE_PATH \
    --image_path $IMAGE_PATH

echo "2. Feature matching"
colmap exhaustive_matcher \
    --database_path $DATABASE_PATH

echo "3. Sparse reconstruction"
colmap mapper \
    --database_path $DATABASE_PATH \
    --image_path $IMAGE_PATH \
    --output_path $SPARSE_PATH


echo "4. Image undistortion (required for dense reconstruction)"
mkdir -p $PROJECT_PATH/dense
colmap image_undistorter \
    --image_path $IMAGE_PATH \
    --input_path $SPARSE_PATH/0 \
    --output_path $PROJECT_PATH/dense \
    --output_type COLMAP

echo "5. Dense reconstruction (Patch Match Stereo)"
# Note: This step requires a GPU to be efficient.
colmap patch_match_stereo \
    --workspace_path $PROJECT_PATH/dense \
    --workspace_format COLMAP \
    --PatchMatchStereo.geom_consistency true

echo "6. Stereo fusion"
colmap stereo_fusion \
    --workspace_path $PROJECT_PATH/dense \
    --workspace_format COLMAP \
    --input_type geometric \
    --output_path $PROJECT_PATH/dense/fused.ply

echo "7. Mesh generation (Poisson)"
# Note: Lowering trim value from default 10 to 1 to preserve more of the model
colmap poisson_mesher \
    --input_path $PROJECT_PATH/dense/fused.ply \
    --output_path $PROJECT_PATH/dense/meshed_poisson.ply \
    --PoissonMeshing.trim 1

echo "8. Mesh generation (Delaunay)"
# Alternative meshing method that can be more robust for some datasets
colmap delaunay_mesher \
    --input_path $PROJECT_PATH/dense \
    --output_path $PROJECT_PATH/dense/meshed_delaunay.ply

echo "Reconstruction completed. Output available in $PROJECT_PATH"

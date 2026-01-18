# COLMAP Lego Reconstruction Project

This project provides a skeleton for reconstructing a 3D model from 2D Lego photos using COLMAP in a GPU-accelerated Docker container.

## Project Structure

- `data/`: Contains the input images (downloaded automatically).
- `output/`: Contains the reconstruction results (sparse/dense models, database).
- `scripts/`:
    - `download_data.sh`: Downloads the NeRF Lego dataset.
    - `reconstruct.sh`: Runs the COLMAP pipeline (feature extraction, matching, sparse/dense reconstruction).
- `docker-compose.yml`: Orchestrates the container with GPU access using the pre-built `colmap/colmap` image.
- `run.sh`: Main entry point to download data and start reconstruction.

## Prerequisites

- Docker
- NVIDIA Container Toolkit (for GPU acceleration)
- `docker-compose` (V2)

## How to Run

Simply execute the `run.sh` script:

```bash
chmod +x run.sh
./run.sh
```

This will:
1. Download the Lego dataset from the NeRF synthetic collection.
2. Start the reconstruction process using the pre-built COLMAP Docker image.
3. Output the results to the `output/` directory.

The final fused point cloud will be available at `output/dense/fused.ply` and the meshes at `output/dense/meshed_poisson.ply` and `output/dense/meshed_delaunay.ply`.

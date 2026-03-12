#!/usr/bin/env python3
import numpy as np
import pandas as pd
import pyvista as pv

# -----------------------------
# user settings
# -----------------------------
vtk_file = "simulation.vtk"
points_file = "points.csv"
output_file = "sampled_points.csv"

# Fields to extract from the VTK file.
# Example:
# - if "UMean" is a vector field, output column will be "UMeanMag"
# - if "kMean" is a scalar field, output column will be "kMean"
fields_to_extract = ["UMean", "pMean", "vorticityMean"]

# If True, keep all input points in the CSV.
# Points outside the mesh get valid=0 and NaN field values.
keep_all_points = True


# -----------------------------
# read mesh and query points
# -----------------------------
mesh = pv.read(vtk_file)

pts_df = pd.read_csv(points_file)
required_cols = ["x", "y", "z"]
missing = [c for c in required_cols if c not in pts_df.columns]
if missing:
    raise ValueError(f"Missing required columns in {points_file}: {missing}")

points = pts_df[["x", "y", "z"]].to_numpy(dtype=float)

# Create point cloud from input coordinates
query = pv.PolyData(points)

# Sample mesh data at those coordinates
sampled = query.sample(mesh)


# -----------------------------
# build output table
# -----------------------------
out_df = pts_df[["x", "y", "z"]].copy()

# Validity mask: 1 if point was successfully sampled, 0 otherwise
if "vtkValidPointMask" in sampled.array_names:
    out_df["valid"] = sampled["vtkValidPointMask"].astype(int)

available = set(sampled.array_names)

for field in fields_to_extract:
    if field not in available:
        print(f"Warning: field '{field}' not found in sampled data.")
        continue

    arr = np.asarray(sampled[field])

    # scalar field -> keep original name
    if arr.ndim == 1:
        out_df[field] = arr

    # vector field (Nx3) -> write only magnitude
    elif arr.ndim == 2 and arr.shape[1] == 3:
        out_df[f"{field}Mag"] = np.linalg.norm(arr, axis=1)

    # other multi-component arrays -> unsupported here
    else:
        print(f"Warning: field '{field}' has unsupported shape {arr.shape}. Skipping.")

# Drop invalid points if requested
if not keep_all_points and "valid" in out_df.columns:
    out_df = out_df[out_df["valid"] == 1].copy()

# Write CSV
out_df.to_csv(output_file, index=False)

print(f"Written: {output_file}")
print("Available sampled arrays:", list(sampled.array_names))

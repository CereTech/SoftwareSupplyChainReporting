#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
seed_dir="$repo_root/seeds"
download_url="https://www.kaggle.com/api/v1/datasets/download/darkmatternet/open-source-supply-chain-risk-graph"
temp_dir="$(mktemp -d)"
trap 'rm -rf "$temp_dir"' EXIT

if ! command -v curl >/dev/null 2>&1; then
  echo "curl is required to download the dataset." >&2
  exit 1
fi
if ! command -v unzip >/dev/null 2>&1; then
  echo "unzip is required to extract the dataset." >&2
  exit 1
fi

echo "Downloading the Kaggle dataset..."
curl --fail --location --retry 3 \
  --output "$temp_dir/dataset.zip" \
  "$download_url"

mkdir "$temp_dir/extracted"
unzip -q "$temp_dir/dataset.zip" -d "$temp_dir/extracted"

files=(
  collection_failures.csv
  data_dictionary.csv
  dependency_edges.csv
  dependency_nodes.csv
  ecosystem_summary.csv
  package_risk_snapshot.csv
  vulnerability_package_map.csv
)

mkdir -p "$seed_dir"
for file in "${files[@]}"; do
  source_file="$(find "$temp_dir/extracted" -type f -name "$file" -print -quit)"
  if [[ -z "$source_file" ]]; then
    echo "Expected dataset file not found: $file" >&2
    exit 1
  fi
done

for file in "${files[@]}"; do
  source_file="$(find "$temp_dir/extracted" -type f -name "$file" -print -quit)"
  cp "$source_file" "$seed_dir/$file"
done

echo "Dataset CSVs are ready in $seed_dir. Existing seed files with these names were replaced."

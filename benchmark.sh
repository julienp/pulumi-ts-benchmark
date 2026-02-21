#!/bin/bash

export PULUMI_CONFIG_PASSPHRASE=""

# Array of folders to benchmark
folders=("default" "esm" "javascript" "tsnode10" "tsx" "type-stripping")

# Create results directory
mkdir -p results

echo "======================================"
echo "Setup"
echo "======================================"

for folder in "${folders[@]}"; do
  if [ -d "$folder" ]; then
    echo "Installing dependencies in ${folder}"
    cd "$folder" || exit 1
    npm install --loglevel=silent
    pulumi stack select dev || pulumi stack init dev
    cd .. || exit 1
  fi
done

# Compile the tsc example
if [ -d "tsc" ]; then
  cd "tsc" || exit 1
  npm run build || true # Emits an error about VpcEndpointSpecArgs, but the code is compiled
  cd .. || exit 1
fi

echo ""
echo "======================================"
echo "Starting benchmarks"
echo "======================================"
echo ""

for folder in "${folders[@]}"; do
  echo "======================================"
  echo "Benchmarking: $folder"
  echo "======================================"

  if [ -d "$folder" ]; then
    cd "$folder" || exit 1
    hyperfine "pulumi preview" --export-json "../results/${folder}.json"
    cd .. || exit 1
  fi

done

# Benchmark TypeScript compiler speeds in tsc folder
echo "======================================"
echo "Benchmarking: tsc - npm run build"
echo "======================================"

if [ -d "tsc" ]; then
  cd "tsc" || exit 1
  # Emits an error about VpcEndpointSpecArgs
  hyperfine "npm run build" --ignore-failure --export-json "../results/tsc-build.json"
  cd .. || exit 1
fi

echo "======================================"
echo "Benchmarking: tsgo - npm run buildGo"
echo "======================================"

if [ -d "tsc" ]; then
  cd "tsc" || exit 1
  # Emits an error about namespaces
  hyperfine "npm run buildGo" --ignore-failure --export-json "../results/tsc-buildGo.json"
  cd .. || exit 1
fi

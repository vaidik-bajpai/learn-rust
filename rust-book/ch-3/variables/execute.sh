#!/bin/bash

# Auto-discover and run all Cargo binaries
echo "🦀 Running all binaries in $(pwd)..."

# Get all binary names from Cargo.toml or src/bin/
bins=$(cargo metadata --format-version 1 | jq -r '.packages[] | .targets[] | select(.kind[]=="bin") | .name' 2>/dev/null || ls src/bin/*.rs | sed 's|src/bin/||; s|\.rs$||')

if [ -z "$bins" ]; then
  echo "❌ No binaries found. Check src/bin/ or Cargo.toml [[bin]] sections."
  exit 1
fi

for bin in $bins; do
  echo "🚀 Running $bin..."
  cargo run --bin "$bin"
  echo "---"
done

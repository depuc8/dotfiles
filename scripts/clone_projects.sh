#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${HOME}/Projects"
OWNER="depuc8"

mkdir -p "${TARGET_DIR}"
cd "${TARGET_DIR}"

REPOS=(
  "buddy-zero"
  "Ember"
  "Flowd"
  "CrewAI-Research-Crew"
  "databricks-ps-buildathon"
  "LogSleuth"
  "GraphPlotter"
  "RedisLite"
  "RWX-buildathon"
  "ProcureAgent"
  "hearth"
  "Ybus"
  "EvalKit"
  "dumalloc"
  "Data-Structures"
  "huffman-compressor"
  "GaussianSolver"
  "Pre-Christmas-2026-College-Program-Planner"
  "Port-Scanner-C"
  "DC-DC-Converters"
  "linear-allocator"
  "depuc"
  "DynamicArrays"
  "TermsLens"
)

for repo in "${REPOS[@]}"; do
  if [ -d "${TARGET_DIR}/${repo}/.git" ]; then
    echo "Skipping ${repo} (already exists in ${TARGET_DIR})"
  else
    echo "Cloning ${OWNER}/${repo}..."
    git clone "git@github.com:${OWNER}/${repo}.git" "${TARGET_DIR}/${repo}"
  fi
done

echo "Done! Cloned/checked ${#REPOS[@]} repositories into ${TARGET_DIR}."

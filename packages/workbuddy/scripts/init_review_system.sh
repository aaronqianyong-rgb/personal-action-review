#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <workspace-root>" >&2
  exit 2
fi

target_root=$1
script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
skill_dir=$(dirname -- "$script_dir")
assets_dir="$skill_dir/assets"

mkdir -p \
  "$target_root/000-system" \
  "$target_root/goals/annual" \
  "$target_root/goals/monthly" \
  "$target_root/goals/weekly" \
  "$target_root/projects" \
  "$target_root/tasks" \
  "$target_root/metrics" \
  "$target_root/journal" \
  "$target_root/insight/pattern"

install_if_missing() {
  source_file=$1
  destination_file=$2

  if [[ -e "$destination_file" ]]; then
    echo "SKIP  $destination_file (already exists)"
    return
  fi

  cp "$source_file" "$destination_file"
  echo "CREATE $destination_file"
}

install_if_missing "$assets_dir/review-state-template.md" "$target_root/000-system/review-state.md"
install_if_missing "$assets_dir/opc-profile-template.md" "$target_root/000-system/opc-profile.md"
install_if_missing "$assets_dir/review-profile-template.md" "$target_root/000-system/review-profile.md"
install_if_missing "$assets_dir/hypotheses-template.md" "$target_root/insight/hypotheses.md"
install_if_missing "$assets_dir/identity-template.md" "$target_root/goals/identity.md"
install_if_missing "$assets_dir/annual-goals-template.md" "$target_root/goals/annual/current.md"
install_if_missing "$assets_dir/active-projects-template.md" "$target_root/projects/active.md"
install_if_missing "$assets_dir/task-inbox-template.md" "$target_root/tasks/inbox.md"
install_if_missing "$assets_dir/metrics-dashboard-template.md" "$target_root/metrics/dashboard.md"

echo "OPC Action OS initialized at: $target_root"
echo "Next: choose opc or personal mode, then define one direction and up to three active projects."

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

case "${1:-}" in
  "") kernel_args=() ;;
  --independent|--paranoid) kernel_args=(--paranoid) ;;
  *) printf 'Usage: %s [--paranoid|--independent]\n' "$0" >&2; exit 2 ;;
esac
[[ $# -le 1 ]] || exit 2

mkdir -p .lake/release-verification
logs=$(mktemp -d .lake/release-verification/run.XXXXXX)
trap 'status=$?; printf "overall\t%s\n" "$status" >> "$logs/status.tsv"' EXIT

run() {
  local name=$1 status=0
  shift
  printf '%q ' "$@" > "$logs/$name.command"
  printf '\n' >> "$logs/$name.command"
  "$@" > "$logs/$name.log" 2>&1 || status=$?
  printf '%s\t%s\n' "$name" "$status" | tee -a "$logs/status.tsv"
  tail -n 10 "$logs/$name.log"
  return "$status"
}

check_toolchain() {
  [[ $(uname -s) == Linux ]] || return 2
  [[ $(cat lean-toolchain) == leanprover/lean4:v4.35.0 ]] || return 2
  local version
  version=$(lean --version) || return 2
  printf '%s\n' "$version"
  [[ $version == *"commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc,"* ]]
}

echo "Verification evidence: $logs"
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-2}"
export LAKE_NO_CACHE=1
unset COMPARATOR_BWRAP
run source-snapshot python3 verification/check.py
run toolchain check_toolchain
run sandbox bwrap --unshare-all --ro-bind / / --dev /dev --proc /proc -- /bin/true
run comparator timeout --kill-after=30s "${COMPARATOR_TIMEOUT:-90m}" \
  lake comparator --config=comparators/comparator.json "${kernel_args[@]}"
run production-build lake build
run statement-and-axiom-check lake env lean verification/Check.lean
run axiom-policy python3 verification/check.py --axiom-log "$logs/statement-and-axiom-check.log"

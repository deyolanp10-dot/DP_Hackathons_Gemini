#!/usr/bin/env bash
# Check that an entry is safe to publish. Prints file:line only, never the match.
# Usage: scripts/check-public.sh entries/<event>-<project>
# Reads current text files that git tracks or would add. Does not read git
# history, images, PDFs or archive contents.
set -euo pipefail

[[ $# -eq 1 && -d $1 ]] || { echo "Usage: $0 <entry-folder>" >&2; exit 2; }
root=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
terms_file=${PRIVATE_TERMS_FILE:-$root/.private-terms}
[[ ! -f $terms_file ]] || terms_file=$(realpath "$terms_file")
cd "$1"

failed=0
report() { # label, findings
  [[ -z $2 ]] && return
  failed=1
  printf 'FAIL %s\n' "$1"
  sort -u <<<"$2" | sed 's/^/  /'
}
# grep exits 1 for "no match"; anything higher is a real error.
search() {
  local out rc=0
  out=$(grep -HnI "$@") || rc=$?
  (( rc <= 1 )) || { echo "Search failed" >&2; exit 2; }
  [[ -z $out ]] || cut -d: -f1,2 <<<"$out"
}

files=()
while IFS= read -r -d '' f; do
  if [[ -f $f ]]; then files+=("./$f"); fi
done < <(git ls-files -z --cached --others --exclude-standard -- .)
(( ${#files[@]} )) || { echo "No files to check in $1" >&2; exit 2; }
names=$(printf '%s\n' "${files[@]}")

report "credential file" "$(grep -iE '/(\.env(\..+)?|credentials[^/]*\.json|service[-_]?account[^/]*\.json|id_(rsa|ed25519)|[^/]+\.(pem|key|p12|pfx))$' <<<"$names" | grep -vE '/\.env\.example$' || true)"
report "archive (contents can't be checked)" "$(grep -iE '\.(zip|7z|rar|tar|tgz|gz|bz2|xz)$' <<<"$names" || true)"

key_formats='AIza[0-9A-Za-z_-]{35}|sk-[A-Za-z0-9_-]{20,}|[sr]k_live_[0-9A-Za-z]{16,}|whsec_[0-9A-Za-z]{16,}|gh[pousr]_[A-Za-z0-9]{36,}|github_pat_[A-Za-z0-9_]{20,}|xox[abprs]-[A-Za-z0-9-]{10,}|A(KIA|SIA)[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY'
hits=$(search -E -e "$key_formats" -- "${files[@]}")
report "possible secret" "$hits"
hits=$(search -iE -e "(api_?key|secret|token|password)[a-z0-9_]*[\"']?[[:space:]]*[:=][[:space:]]*[\"'][^\"'[:space:]]{12,}[\"']" -- "${files[@]}")
report "possible hard-coded credential" "$hits"

terms=''
[[ ! -f $terms_file ]] || terms=$(tr -d '\r' <"$terms_file" | grep -vE '^[[:space:]]*(#|$)' || true)
if [[ -z $terms ]]; then
  report "private terms not checked" "add one term per line to .private-terms in the repo root"
else
  hits=$(search -iF -e "$terms" -- "${files[@]}")
  report "private term in file" "$hits"
  report "private term in file name" "$(grep -iF -e "$terms" <<<"$names" || true)"
fi

docs=()
for f in "${files[@]}"; do
  if [[ $f == *.md ]]; then docs+=("$f"); fi
done
if (( ${#docs[@]} )); then
  hits=$(search -F -e '{{' -- "${docs[@]}")
  report "unfilled placeholder" "$hits"
fi

if (( failed )); then echo "Not ready to publish."; exit 1; fi
echo "OK: ${#files[@]} files checked. Still check history, images and video by hand."

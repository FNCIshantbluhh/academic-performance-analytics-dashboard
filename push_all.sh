#!/usr/bin/env bash
# Pushes the five project zips to your EXISTING (empty) GitHub repos.
# Put this script in the same folder as the five .zip files, then run:
#     ./push_all.sh
set -e
USER_NAME="${1:-FNCIshantbluhh}"
REPOS=(
  python-trivia-game
  data-wrangler-analytics-tool
  student-record-management-system
  student-academic-management-oop
  academic-performance-analytics-dashboard
)

# Extract a zip using whatever is available (unzip, or Python's built-in zipfile)
extract() {
  if command -v unzip >/dev/null 2>&1; then unzip -q "$1"
  elif command -v python >/dev/null 2>&1; then python -m zipfile -e "$1" .
  elif command -v python3 >/dev/null 2>&1; then python3 -m zipfile -e "$1" .
  elif command -v py >/dev/null 2>&1; then py -m zipfile -e "$1" .
  else echo "Need unzip or Python to extract $1"; exit 1; fi
}

for r in "${REPOS[@]}"; do
  echo "=== $r ==="
  [ -f "$r.zip" ] || { echo "Missing $r.zip in this folder"; exit 1; }
  rm -rf "$r"
  extract "$r.zip"
  cd "$r"
  sed -i.bak "s/YOUR_USERNAME/$USER_NAME/g" README.md && rm -f README.md.bak
  git init -q -b main
  git add .
  git commit -q -m "Initial commit: $r"
  git remote add origin "https://github.com/$USER_NAME/$r.git"
  git push -u origin main
  cd ..
done
echo "All done. Check https://github.com/$USER_NAME?tab=repositories"

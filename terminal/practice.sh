#!/usr/bin/env bash
# Run in Git Bash. Only files in a new temporary practice folder are changed.
set -euo pipefail
exercise_dir=$(mktemp -d "${TMPDIR:-/tmp}/sql-terminal-practice.XXXXXX")
cd "$exercise_dir"
echo 'Git Bash: directory and file practice'
bash --version | head -n 1
git --version
# Display commands as well as their actual output.
set -x
pwd
mkdir practice
cd practice
touch notes.txt
echo "Learning SQL" > notes.txt
echo "Practising Bash" >> notes.txt
cat notes.txt
head -n 1 notes.txt
ls -a
# Verify before deleting only the scratch file created above.
test "$(cat notes.txt)" = $'Learning SQL\nPractising Bash'
rm notes.txt
cd ..
rmdir practice
test ! -e practice
set +x
cd ..
rmdir "$exercise_dir"
echo 'PASS: file contents checked; scratch directory removed.'

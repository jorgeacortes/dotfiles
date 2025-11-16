#!/bin/bash

set -e  # Exit on any error

USER_FOLDER="${HOME:-/home/user}"  

echo "Launching setup.sh"
# Provide git user and email via stdin
printf "user\nuser@example.com\n" | bash setup.sh

echo "Test: .bash_config copied"
test -f $USER_FOLDER/.bash_config || { echo "ERROR: .bash_config not found"; exit 1; }
echo "✓ .bash_config exists"

echo "Test: .bash_local copied"
test -f $USER_FOLDER/.bash_local || { echo "ERROR: .bash_local not found"; exit 1; }
echo "✓ .bash_local exists"

echo "Test: .bash_profile copied"
test -f $USER_FOLDER/.bash_profile || { echo "ERROR: .bash_profile not found"; exit 1; }
echo "✓ .bash_profile exists"

echo "Test: .bashrc includes .bash_config"
grep -q "\.bash_config" $USER_FOLDER/.bashrc || { echo "ERROR: .bashrc doesn't source .bash_config"; exit 1; }
echo "✓ .bashrc sources .bash_config"

echo "Test: git configuration"
grep -q "name = user" $USER_FOLDER/.gitconfig || { echo "ERROR: git user not configured"; exit 1; }
grep -q "email = user@example.com" $USER_FOLDER/.gitconfig || { echo "ERROR: git email not configured"; exit 1; }
echo "✓ Git user and email configured"

echo "Test: git hooks folder created"
test -d $USER_FOLDER/.others/githooks || { echo "ERROR: githooks folder not created"; exit 1; }
test -f $USER_FOLDER/.others/githooks/pre-commit || { echo "ERROR: pre-commit hook not copied"; exit 1; }
test -f $USER_FOLDER/.others/githooks/pre-push || { echo "ERROR: pre-push hook not copied"; exit 1; }
test -f $USER_FOLDER/.others/githooks/common.sh || { echo "ERROR: common.sh not copied"; exit 1; }
echo "✓ Git hooks installed"

echo "Test: diff-so-fancy installed"
test -f $USER_FOLDER/.others/diff-so-fancy || { echo "ERROR: diff-so-fancy not installed"; exit 1; }
test -x $USER_FOLDER/.others/diff-so-fancy || { echo "ERROR: diff-so-fancy not executable"; exit 1; }
echo "✓ diff-so-fancy installed and executable"

echo "Test: .gitignore copied"
test -f $USER_FOLDER/.others/.gitignore || { echo "ERROR: .gitignore not copied"; exit 1; }
echo "✓ .gitignore copied"

echo "Test: commit template copied"
test -f $USER_FOLDER/.others/commit-template.txt || { echo "ERROR: commit-template.txt not copied"; exit 1; }
echo "✓ commit-template.txt copied"

echo "Test: bash_profile sources bashrc and bash_config"
grep -q "\.bashrc" $USER_FOLDER/.bash_profile || { echo "WARNING: .bash_profile doesn't source .bashrc (may be macOS-specific)"; }
grep -q "\.bash_config" $USER_FOLDER/.bash_profile || { echo "ERROR: .bash_profile doesn't source .bash_config"; exit 1; }
grep -q "\.bash_local" $USER_FOLDER/.bash_profile || { echo "ERROR: .bash_profile doesn't source .bash_local"; exit 1; }
echo "✓ .bash_profile properly sources configuration files"

echo ""
echo "All tests passed! ✓"

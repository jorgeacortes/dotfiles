#!/bin/bash

# Automatic setup of bash, git  and other config in a linux machine

echo "Configuring environment"
INSTALL_FOLDER=${HOME}/.others

echo "Copying .bash_config"
cp -f bash_config ${HOME}/.bash_config

echo "Copying .bash_local"
# We won't replace bash_local since default one is empty
if [ -f ${HOME}/.bash_local ]; then
  echo ".bash_local already present. Not replacing."
else
  cp bash_local ${HOME}/.bash_local
fi

echo "Copying .bash_profile"
cp -f bash_profile ${HOME}/.bash_profile

# VIM configuration
# -- Commented out, now using default lazyvim
# TODO: Install vim / lazyvim
echo "Install lazyvim yourself"

# Custom path folder
echo "Creating custom folder for adding custom items to PATH ${INSTALL_FOLDER}"
if [ -f ${INSTALL_FOLDER} ]; then
  echo "${INSTALL_FOLDER} already exists."
else
  mkdir ${INSTALL_FOLDER}
fi

echo "Copying bash-scripts to ${INSTALL_FOLDER}/bash-scripts"
cp -r bash-scripts ${INSTALL_FOLDER}/

# Git configuration
GITHOOKS_FOLDER=${INSTALL_FOLDER}/githooks
echo "Creating githooks folder at ${GITHOOKS_FOLDER}"
if [ -f ${GITHOOKS_FOLDER} ]; then
  echo "${GITHOOKS_FOLDER} already exists."
else
  mkdir ${GITHOOKS_FOLDER}
fi

echo "Copying global git hooks"
cp -f git/pre-push ${GITHOOKS_FOLDER}
cp -f git/pre-commit ${GITHOOKS_FOLDER}
cp -f git/common.sh ${GITHOOKS_FOLDER}
chmod +x ${GITHOOKS_FOLDER}/pre-push
chmod +x ${GITHOOKS_FOLDER}/pre-commit
chmod +x ${GITHOOKS_FOLDER}/common.sh

echo "Configuring git: .gitconfig, global .gitignore and commit-template"
cp -f git/commit-template.txt ${INSTALL_FOLDER}
cp -f git/gitconfig ${HOME}/.gitconfig
# Empty for now
cp -f git/gitignore ${INSTALL_FOLDER}/.gitignore

echo "Installing diff-so-fancy for improving diffs"
# Download directly to install folder to avoid permission issues
curl -o ${INSTALL_FOLDER}/diff-so-fancy https://raw.githubusercontent.com/so-fancy/diff-so-fancy/master/third_party/build_fatpack/diff-so-fancy
chmod +x ${INSTALL_FOLDER}/diff-so-fancy

echo "Enter your git user:"
echo "Username: (between \" \")"
read user
echo "Email:"
echo "If you're configuring Github email follow his format: username@users.noreply.github.com"
read mail

git config --global user.name $user
git config --global user.email $mail

echo "Git config done"

# Bash config
echo "Including .bash_config at the end of .bashrc for non invasive configuration"
echo "
if [ -f ${HOME}/.bash_config ]; then
    . ${HOME}/.bash_config
fi" >>${HOME}/.bashrc

# Log
echo "Saving installation_log.txt"
# Handle git ownership issues in Docker/container environments
if git rev-parse --git-dir >/dev/null 2>&1; then
    # Add current directory as safe if we're in a git repo (for Docker volumes)
    if [ -d .git ]; then
        git config --global --add safe.directory "$(pwd)" 2>/dev/null || true
    fi
    HASH=$(git rev-parse HEAD 2>/dev/null || echo "unknown")
else
    HASH="unknown"
fi
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
# Only write log if we have write permissions to current directory
if [ -w . ] 2>/dev/null; then
    echo "[$TIMESTAMP] $HASH" >>installation_log.txt
else
    echo "Skipping installation_log.txt (no write permission in current directory)"
fi
echo "Configuration done, configuration commit hash: $HASH"

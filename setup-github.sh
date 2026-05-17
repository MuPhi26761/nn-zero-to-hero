#!/usr/bin/env bash
#
# One-shot script to:
#   1. initialise git locally UNDER YOUR OWN IDENTITY
#   2. make the first commit
#   3. create the GitHub repository via the `gh` CLI
#   4. push
#
# Requirements:
#   - `git` installed
#   - `gh` installed and authenticated (`gh auth login`)
#
# Usage:
#   bash setup-github.sh
#
# This script does NOT run any commits before your identity is configured,
# so the only author/committer on every commit will be YOU.

set -euo pipefail

# ---- 1. Collect your identity --------------------------------------------------

read -rp "Your full name (for git commits, e.g. 'Jane Doe'): " GIT_NAME
read -rp "Your email (for git commits, e.g. 'jane@doe.com'): " GIT_EMAIL
read -rp "Your GitHub username: " GH_USER
read -rp "Repository name [nn-zero-to-hero]: " REPO_NAME
REPO_NAME=${REPO_NAME:-nn-zero-to-hero}
read -rp "Visibility [public/private] (default: public): " VISIBILITY
VISIBILITY=${VISIBILITY:-public}

# ---- 2. Patch placeholders in the project files --------------------------------

echo ">> Replacing placeholders..."
# README
sed -i.bak "s|USERNAME|${GH_USER}|g" README.md && rm README.md.bak
# LICENSE
sed -i.bak "s|YOUR_NAME|${GIT_NAME}|g" LICENSE && rm LICENSE.bak
# pyproject.toml
sed -i.bak "s|YOUR_NAME|${GIT_NAME}|g" pyproject.toml && rm pyproject.toml.bak

# ---- 3. Initialise git LOCALLY (repo-scoped identity, no global mutation) ------

echo ">> Initialising local git repository..."
git init -q -b main
git config user.name  "${GIT_NAME}"
git config user.email "${GIT_EMAIL}"
git config commit.gpgsign false

# ---- 4. First commit under YOUR identity ---------------------------------------

git add .
git commit -q -m "chore: initial project scaffolding"

# ---- 5. Create the GitHub repo and push ----------------------------------------

echo ">> Creating GitHub repository ${GH_USER}/${REPO_NAME} (${VISIBILITY})..."
gh repo create "${GH_USER}/${REPO_NAME}" \
    --"${VISIBILITY}" \
    --source=. \
    --remote=origin \
    --push \
    --description "Faithful from-scratch reimplementations of Karpathy's Neural Networks: Zero to Hero series."

echo
echo ">> Done."
echo ">> Repo: https://github.com/${GH_USER}/${REPO_NAME}"
echo ">> Local identity (commit author): ${GIT_NAME} <${GIT_EMAIL}>"

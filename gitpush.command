#!/bin/bash

cd "`dirname "$0"`"

# Bash colours
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[0;93m'
NC='\033[0m' # No Color

if [ -z "$(git status --porcelain)" ]; then 
  echo -e "${GREEN}No uncommitted git changes!${NC}"
  exit 1
fi 

git status

echo "Commit description:"
read commitDesc #-i "Updated docs."

git add --all
# git add .
git commit -m "$commitDesc"
git push

git status

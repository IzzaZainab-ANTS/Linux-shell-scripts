#!/bin/bash

echo "Enter repository path:"
read repo

if [ ! -d "$repo" ]; then
    echo "Error: Directory does not exist."
    exit 1
fi

cd "$repo" || {
    echo "Error: Cannot access repository."
    exit 1
}

if [ ! -d ".git" ]; then
    echo "Error: This is not a Git repository."
    exit 1
fi

if [ -z "$(git status --porcelain)" ]; then
    echo "No changes to commit."
    exit 0
fi

echo "Enter commit message:"
read message

git add .

if [ $? -ne 0 ]; then
    echo "Error: Failed to stage files."
    exit 1
fi

git commit -m "$message"

if [ $? -ne 0 ]; then
    echo "Error: Commit failed."
    exit 1
fi

branch=$(git branch --show-current)

git push -u origin "$branch"

if [ $? -ne 0 ]; then
    echo "Error: Push failed."
    exit 1
fi

echo "Repository updated successfully!"
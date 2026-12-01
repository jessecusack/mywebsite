#!/bin/sh
# Build the site into the public/ submodule and push it to GitHub Pages.
# Usage: ./deploy.sh [commit message]

# If a command fails then the deploy stops
set -e
cd "$(dirname "$0")"

# Without its own repository, the git commands below would act on this one.
if [ ! -e public/.git ]; then
	echo "public/ is not initialised. Run: git submodule update --init" >&2
	exit 1
fi

printf "\033[0;32mDeploying updates to GitHub...\033[0m\n"

pnpm install --frozen-lockfile

# Empty public/ first so files deleted from the source are also removed from the live site.
find public -mindepth 1 -maxdepth 1 ! -name .git -exec rm -rf {} +

hugo --gc --minify
pnpm run pagefind

cd public
git add --all

msg="rebuilding site $(date)"
if [ -n "$*" ]; then
	msg="$*"
fi
git commit -m "$msg"

git push origin master

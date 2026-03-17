#!/bin/bash
# Tag Cleanup Script for per-diem-calculator
# Run this locally to delete all old tags and create a clean v1.1.7 baseline.
# After running, you can delete this script.

set -e

echo "=== Deleting all remote tags ==="
TAGS=$(git ls-remote --tags origin | grep -v '\^{}' | awk '{print $2}' | sed 's|refs/tags/||')

for tag in $TAGS; do
    echo "Deleting remote tag: $tag"
    git push origin --delete "$tag" || echo "  (failed to delete $tag, may already be gone)"
done

echo ""
echo "=== Deleting all local tags ==="
git tag -l | xargs -r git tag -d

echo ""
echo "=== Creating clean v1.1.7 tag ==="
git tag -a v1.1.7 -m "v1.1.7 - Stable v1 baseline release"

echo ""
echo "=== Pushing new tag ==="
git push origin v1.1.7

echo ""
echo "=== Done! ==="
echo "Your repo now has a single clean tag: v1.1.7"
echo ""
echo "Going forward, use proper semver:"
echo "  - Bug fix:     npm version patch  -> 1.1.8"
echo "  - New feature: npm version minor  -> 1.2.0"
echo "  - Breaking:    npm version major  -> 2.0.0"
echo ""
echo "You can safely delete this script now:"
echo "  rm cleanup-tags.sh"

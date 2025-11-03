#!/bin/bash

# Smart Home Control Panel - Home Assistant Addon Package Script
# This script packages the addon for easy deployment to Home Assistant

set -e

echo "=================================================="
echo "Smart Home Control Panel - Addon Packager"
echo "=================================================="
echo ""

# Get the script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# Create output directory
OUTPUT_DIR="$PROJECT_ROOT/addon-package"
ADDON_DIR="$OUTPUT_DIR/smart-home-control"

echo "📦 Creating package directory..."
rm -rf "$OUTPUT_DIR"
mkdir -p "$ADDON_DIR"

echo "📋 Copying addon configuration files..."
cp "$SCRIPT_DIR/config.json" "$ADDON_DIR/"
cp "$SCRIPT_DIR/Dockerfile" "$ADDON_DIR/"
cp "$SCRIPT_DIR/run.sh" "$ADDON_DIR/"
cp "$SCRIPT_DIR/README.md" "$ADDON_DIR/"

echo "📂 Copying application files..."
cp -r "$PROJECT_ROOT/client" "$ADDON_DIR/"
cp -r "$PROJECT_ROOT/server" "$ADDON_DIR/"
cp -r "$PROJECT_ROOT/shared" "$ADDON_DIR/"

echo "📄 Copying configuration files..."
cp "$PROJECT_ROOT/package.json" "$ADDON_DIR/"
cp "$PROJECT_ROOT/package-lock.json" "$ADDON_DIR/" 2>/dev/null || echo "Note: package-lock.json not found"
cp "$PROJECT_ROOT/tsconfig.json" "$ADDON_DIR/"
cp "$PROJECT_ROOT/vite.config.ts" "$ADDON_DIR/"
cp "$PROJECT_ROOT/tailwind.config.ts" "$ADDON_DIR/"
cp "$PROJECT_ROOT/postcss.config.js" "$ADDON_DIR/"
cp "$PROJECT_ROOT/drizzle.config.ts" "$ADDON_DIR/"

echo "🧹 Cleaning up unnecessary files..."
find "$ADDON_DIR" -name "node_modules" -type d -exec rm -rf {} + 2>/dev/null || true
find "$ADDON_DIR" -name ".git" -type d -exec rm -rf {} + 2>/dev/null || true
find "$ADDON_DIR" -name ".DS_Store" -delete 2>/dev/null || true

echo "📦 Creating installation package..."
cd "$OUTPUT_DIR"
tar -czf smart-home-control-addon.tar.gz smart-home-control/

echo ""
echo "✅ Package created successfully!"
echo ""
echo "📍 Package location:"
echo "   $OUTPUT_DIR/smart-home-control/"
echo ""
echo "📦 Compressed package:"
echo "   $OUTPUT_DIR/smart-home-control-addon.tar.gz"
echo ""
echo "📖 Next steps:"
echo "   1. Copy the 'smart-home-control' folder to your Home Assistant:"
echo "      scp -r $OUTPUT_DIR/smart-home-control root@homeassistant.local:/addons/"
echo ""
echo "   2. Or extract the tar.gz on your HA machine:"
echo "      tar -xzf smart-home-control-addon.tar.gz -C /addons/"
echo ""
echo "   3. In Home Assistant:"
echo "      - Go to Settings → Add-ons → Add-on Store"
echo "      - Click ⋮ → Repositories"
echo "      - Add: /addons/smart-home-control"
echo "      - Install and configure the addon"
echo ""
echo "=================================================="

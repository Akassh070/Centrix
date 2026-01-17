#!/bin/bash

# Script to fix Wine security issue on macOS

echo "=========================================="
echo "Fixing Wine Security Issue"
echo "=========================================="
echo ""

WINE_APP="/opt/homebrew/Caskroom/wine-stable/11.0/Wine Stable.app"

if [ ! -d "$WINE_APP" ]; then
    echo "❌ Wine app not found at: $WINE_APP"
    echo "Please make sure Wine is installed first."
    exit 1
fi

echo "✅ Found Wine app"
echo ""

# Remove quarantine attribute
echo "Removing quarantine attribute..."
xattr -d com.apple.quarantine "$WINE_APP" 2>/dev/null
xattr -cr "$WINE_APP" 2>/dev/null

echo "✅ Quarantine attribute removed"
echo ""
echo "=========================================="
echo "Next Steps:"
echo "=========================================="
echo ""
echo "Option 1: Right-click and Open (Easiest)"
echo "  1. Open Finder"
echo "  2. Navigate to: /opt/homebrew/Caskroom/wine-stable/11.0/"
echo "  3. Right-click on 'Wine Stable.app'"
echo "  4. Select 'Open' (not double-click)"
echo "  5. Click 'Open' in the security dialog"
echo ""
echo "Option 2: Use Terminal"
echo "  Run: open '/opt/homebrew/Caskroom/wine-stable/11.0/Wine Stable.app'"
echo ""
echo "After allowing Wine once, you can run CentrixLite with:"
echo "  ./run_centrixlite.sh"
echo ""


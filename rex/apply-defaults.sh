#!/usr/bin/env bash
set -euo pipefail

# Apply Rex macOS UI preferences.
# Quit Rex before running (or restart Rex afterward) so all settings take effect.

DOMAIN="com.superlogical.rex"

defaults write "$DOMAIN" "Workspace.appearance" -string "dark"
defaults write "$DOMAIN" "Workspace.interfaceStyle" -string "useTheme"

defaults write "$DOMAIN" "Workspace.sidebarPosition" -string "left"
defaults write "$DOMAIN" "Workspace.sidebarShowsActivity" -int 0
defaults write "$DOMAIN" "Workspace.sidebarTextPointSize" -int 14

defaults write "$DOMAIN" "Workspace.tabBarEdge" -string "top"
defaults write "$DOMAIN" "Workspace.tabIconCount" -int 3
defaults write "$DOMAIN" "Workspace.tabIconTintMode" -string "off"
defaults write "$DOMAIN" "Workspace.tabStyle" -string "vertical"

defaults write "$DOMAIN" "Workspace.terminalCursorStyle" -string "block"
defaults write "$DOMAIN" "Workspace.terminalFontName" -string "FiraCode Nerd Font Mono"
defaults write "$DOMAIN" "Workspace.terminalFontPointSize" -int 16
defaults write "$DOMAIN" "Workspace.terminalFontStyle" -string "Retina"

echo "Applied Rex defaults."
echo "Note: Import the Banana Blueberry theme manually in Rex:"
echo "  Settings > Theme > Import -> ~/.dotfiles/rex/themes/Banana Blueberry"

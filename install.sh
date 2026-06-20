#!/bin/bash
# Install obra-superpowers-hermes
# Adapted from obra/superpowers for Hermes Agent

set -e

SKILLS_DIR="${HERMES_HOME:-$HOME/.hermes}/skills/superpowers"

echo "Installing obra-superpowers-hermes to $SKILLS_DIR..."
mkdir -p "$SKILLS_DIR"
cp -r skills/* "$SKILLS_DIR/"
echo "✅ Skills installed"
echo ""
echo "Add this line to your SOUL.md (~/.hermes/SOUL.md):"
echo ""
echo "  ## Superpowers"
echo "  每次对话开始必须 skill_view(name='using-superpowers')。"
echo ""
echo "Done. Start a new Hermes session and Superpowers is active."

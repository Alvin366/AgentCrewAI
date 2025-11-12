#!/bin/bash

# AgentCrewAI Installation Script
# This script installs AgentCrewAI agents to Claude's global agents directory

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
AGENTS_DIR="$HOME/.claude/agents"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
AGENTS_SOURCE="$SCRIPT_DIR/agents"

echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}          AgentCrewAI Installation Script${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}\n"

# Check if agents source directory exists
if [ ! -d "$AGENTS_SOURCE" ]; then
    echo -e "${RED}Error: Agents directory not found at $AGENTS_SOURCE${NC}"
    exit 1
fi

# Count agents
AGENT_COUNT=$(find "$AGENTS_SOURCE" -maxdepth 1 -name "*.md" -type f | wc -l)

echo -e "${YELLOW}Installation Summary:${NC}"
echo -e "  Source Directory: $AGENTS_SOURCE"
echo -e "  Target Directory: $AGENTS_DIR"
echo -e "  Agents to Install: $AGENT_COUNT"
echo ""

# Create target directory if it doesn't exist
if [ ! -d "$AGENTS_DIR" ]; then
    echo -e "${YELLOW}Creating agents directory...${NC}"
    mkdir -p "$AGENTS_DIR"
    echo -e "${GREEN}✓ Created $AGENTS_DIR${NC}\n"
fi

# Check for existing agents
EXISTING_AGENTS=$(find "$AGENTS_DIR" -maxdepth 1 -name "*-agent.md" -type f 2>/dev/null | wc -l)

if [ "$EXISTING_AGENTS" -gt 0 ]; then
    echo -e "${YELLOW}Found $EXISTING_AGENTS existing agent(s).${NC}"
    echo -e "${YELLOW}Do you want to overwrite them? (y/n)${NC}"
    read -r RESPONSE

    if [[ ! "$RESPONSE" =~ ^[Yy]$ ]]; then
        echo -e "${YELLOW}Installation cancelled.${NC}"
        exit 0
    fi
    echo ""
fi

# Install agents
echo -e "${YELLOW}Installing agents...${NC}\n"

INSTALLED=0
FAILED=0

for agent_file in "$AGENTS_SOURCE"/*-agent.md; do
    if [ -f "$agent_file" ]; then
        AGENT_NAME=$(basename "$agent_file")

        # Copy agent file
        if cp "$agent_file" "$AGENTS_DIR/$AGENT_NAME"; then
            echo -e "${GREEN}✓ Installed $AGENT_NAME${NC}"
            ((INSTALLED++))
        else
            echo -e "${RED}✗ Failed to install $AGENT_NAME${NC}"
            ((FAILED++))
        fi
    fi
done

echo ""
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}Installation Complete!${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}\n"

echo -e "${GREEN}Summary:${NC}"
echo -e "  Installed: $INSTALLED agents"
if [ "$FAILED" -gt 0 ]; then
    echo -e "  ${RED}Failed: $FAILED agents${NC}"
fi
echo -e "  Location: $AGENTS_DIR"
echo ""

# Verify installation
echo -e "${YELLOW}Verifying installation...${NC}\n"

INSTALLED_AGENTS=$(find "$AGENTS_DIR" -maxdepth 1 -name "*-agent.md" -type f | sort)

if [ -z "$INSTALLED_AGENTS" ]; then
    echo -e "${RED}Error: No agents found in $AGENTS_DIR${NC}"
    exit 1
fi

echo -e "${GREEN}Installed Agents:${NC}"
while IFS= read -r agent; do
    echo -e "  ${GREEN}✓${NC} $(basename "$agent")"
done <<< "$INSTALLED_AGENTS"

echo ""
echo -e "${GREEN}✓ All agents installed successfully!${NC}\n"

# Next steps
echo -e "${BLUE}Next Steps:${NC}"
echo -e "  1. Read the documentation:"
echo -e "     ${YELLOW}cat $SCRIPT_DIR/docs/AGENT_CREW_SYSTEM_QUICK_START.md${NC}"
echo -e ""
echo -e "  2. Start your first project in Claude Code:"
echo -e "     ${YELLOW}I'm starting a new project: [your project idea]${NC}"
echo -e ""
echo -e "  3. Continue an existing project:"
echo -e "     ${YELLOW}Continue with [Project Name]${NC}"
echo ""

echo -e "${GREEN}🎉 AgentCrewAI is ready to use!${NC}\n"

exit 0

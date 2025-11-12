#!/bin/bash

# AgentCrewAI Update Script
# This script updates AgentCrewAI agents from the local repository

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

AGENTS_DIR="$HOME/.claude/agents"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
AGENTS_SOURCE="$SCRIPT_DIR/agents"

echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}          AgentCrewAI Update Script${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}\n"

# Check if agents source directory exists
if [ ! -d "$AGENTS_SOURCE" ]; then
    echo -e "${RED}Error: Agents directory not found at $AGENTS_SOURCE${NC}"
    exit 1
fi

# Check if agents are installed
if [ ! -d "$AGENTS_DIR" ]; then
    echo -e "${YELLOW}No agents directory found at $AGENTS_DIR${NC}"
    echo -e "${YELLOW}Please run install.sh first.${NC}"
    exit 1
fi

# Count agents
AGENT_COUNT=$(find "$AGENTS_SOURCE" -maxdepth 1 -name "*.md" -type f | wc -l)

echo -e "${YELLOW}Update Summary:${NC}"
echo -e "  Source Directory: $AGENTS_SOURCE"
echo -e "  Target Directory: $AGENTS_DIR"
echo -e "  Agents to Update: $AGENT_COUNT"
echo ""

# List agents to be updated
echo -e "${YELLOW}Agents to update:${NC}\n"

AGENTS_TO_UPDATE=""
for agent_file in "$AGENTS_SOURCE"/*-agent.md; do
    if [ -f "$agent_file" ]; then
        AGENT_NAME=$(basename "$agent_file")

        if [ -f "$AGENTS_DIR/$AGENT_NAME" ]; then
            # Check if file is different
            if ! diff -q "$agent_file" "$AGENTS_DIR/$AGENT_NAME" > /dev/null 2>&1; then
                echo -e "  ${YELLOW}◆${NC} $AGENT_NAME (modified)"
                AGENTS_TO_UPDATE="${AGENTS_TO_UPDATE}${agent_file}\n"
            else
                echo -e "  ${GREEN}✓${NC} $AGENT_NAME (unchanged)"
            fi
        else
            echo -e "  ${BLUE}+${NC} $AGENT_NAME (new)"
            AGENTS_TO_UPDATE="${AGENTS_TO_UPDATE}${agent_file}\n"
        fi
    fi
done

echo ""
echo -e "${YELLOW}Proceed with update? (y/n)${NC}"
read -r RESPONSE

if [[ ! "$RESPONSE" =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}Update cancelled.${NC}"
    exit 0
fi

echo ""
echo -e "${YELLOW}Updating agents...${NC}\n"

UPDATED=0
ADDED=0
FAILED=0

for agent_file in "$AGENTS_SOURCE"/*-agent.md; do
    if [ -f "$agent_file" ]; then
        AGENT_NAME=$(basename "$agent_file")

        if [ -f "$AGENTS_DIR/$AGENT_NAME" ]; then
            # Check if file is different
            if ! diff -q "$agent_file" "$AGENTS_DIR/$AGENT_NAME" > /dev/null 2>&1; then
                if cp "$agent_file" "$AGENTS_DIR/$AGENT_NAME"; then
                    echo -e "${GREEN}✓ Updated $AGENT_NAME${NC}"
                    ((UPDATED++))
                else
                    echo -e "${RED}✗ Failed to update $AGENT_NAME${NC}"
                    ((FAILED++))
                fi
            fi
        else
            # New agent
            if cp "$agent_file" "$AGENTS_DIR/$AGENT_NAME"; then
                echo -e "${GREEN}+ Added $AGENT_NAME${NC}"
                ((ADDED++))
            else
                echo -e "${RED}✗ Failed to add $AGENT_NAME${NC}"
                ((FAILED++))
            fi
        fi
    fi
done

echo ""
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}Update Complete!${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}\n"

echo -e "${GREEN}Summary:${NC}"
echo -e "  Updated: $UPDATED agent(s)"
echo -e "  Added: $ADDED agent(s)"
if [ "$FAILED" -gt 0 ]; then
    echo -e "  ${RED}Failed: $FAILED agent(s)${NC}"
fi
echo ""

if [ "$((UPDATED + ADDED))" -gt 0 ]; then
    echo -e "${GREEN}✓ Agents updated successfully!${NC}\n"
else
    echo -e "${YELLOW}No updates needed. All agents are current.${NC}\n"
fi

exit 0

#!/bin/bash

# AgentCrewAI Uninstall Script
# This script removes AgentCrewAI agents from Claude's global agents directory

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

AGENTS_DIR="$HOME/.claude/agents"

echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}        AgentCrewAI Uninstall Script${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}\n"

# Check if agents directory exists
if [ ! -d "$AGENTS_DIR" ]; then
    echo -e "${YELLOW}Agents directory not found at $AGENTS_DIR${NC}"
    echo -e "${YELLOW}Nothing to uninstall.${NC}"
    exit 0
fi

# List agents to be removed
AGENTS_TO_REMOVE=$(find "$AGENTS_DIR" -maxdepth 1 -name "*-agent.md" -type f | sort)

if [ -z "$AGENTS_TO_REMOVE" ]; then
    echo -e "${YELLOW}No AgentCrewAI agents found in $AGENTS_DIR${NC}"
    echo -e "${YELLOW}Nothing to uninstall.${NC}"
    exit 0
fi

AGENT_COUNT=$(echo "$AGENTS_TO_REMOVE" | wc -l)

echo -e "${YELLOW}Found $AGENT_COUNT agent(s) to remove:${NC}\n"

while IFS= read -r agent; do
    echo -e "  ${RED}✗${NC} $(basename "$agent")"
done <<< "$AGENTS_TO_REMOVE"

echo ""
echo -e "${YELLOW}Are you sure you want to remove these agents? (y/n)${NC}"
read -r RESPONSE

if [[ ! "$RESPONSE" =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}Uninstall cancelled.${NC}"
    exit 0
fi

echo ""
echo -e "${YELLOW}Removing agents...${NC}\n"

REMOVED=0
FAILED=0

while IFS= read -r agent; do
    AGENT_NAME=$(basename "$agent")

    if rm "$agent"; then
        echo -e "${GREEN}✓ Removed $AGENT_NAME${NC}"
        ((REMOVED++))
    else
        echo -e "${RED}✗ Failed to remove $AGENT_NAME${NC}"
        ((FAILED++))
    fi
done <<< "$AGENTS_TO_REMOVE"

echo ""
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}Uninstall Complete!${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}\n"

echo -e "${GREEN}Summary:${NC}"
echo -e "  Removed: $REMOVED agents"
if [ "$FAILED" -gt 0 ]; then
    echo -e "  ${RED}Failed: $FAILED agents${NC}"
fi
echo ""

# Check remaining agents
REMAINING=$(find "$AGENTS_DIR" -maxdepth 1 -name "*-agent.md" -type f 2>/dev/null | wc -l)

if [ "$REMAINING" -eq 0 ]; then
    echo -e "${GREEN}✓ All AgentCrewAI agents removed successfully!${NC}\n"
else
    echo -e "${YELLOW}Warning: $REMAINING agent(s) remain in $AGENTS_DIR${NC}\n"
fi

echo -e "${YELLOW}To reinstall, run:${NC}"
echo -e "  ${BLUE}bash scripts/install.sh${NC}\n"

exit 0

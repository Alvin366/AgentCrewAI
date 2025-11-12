# AgentCrewAI Installation Guide

Complete step-by-step instructions for installing AgentCrewAI from GitHub.

## Table of Contents

1. [Quick Install](#quick-install)
2. [Prerequisites](#prerequisites)
3. [Installation Methods](#installation-methods)
4. [Verification](#verification)
5. [Troubleshooting](#troubleshooting)
6. [Uninstall](#uninstall)
7. [Update](#update)

---

## Quick Install

For the impatient:

```bash
# 1. Clone the repository
git clone https://github.com/your-username/AgentCrewAI.git
cd AgentCrewAI

# 2. Run the installer
bash scripts/install.sh

# 3. Start using it in Claude Code
# "I'm starting a new project: [your idea]"
```

That's it! All 10 agents are now available to your projects.

---

## Prerequisites

### Required

- **Claude Code** - Latest version installed
- **Git** - For cloning the repository
- **Bash** - For running installation scripts

### Optional

- **curl** or **wget** - For downloading via URL

### System Support

- ✅ macOS
- ✅ Linux
- ✅ Windows (WSL/Git Bash)

### Verify Prerequisites

```bash
# Check Claude Code exists
ls ~/.claude/ || echo "Claude Code not found"

# Check git is installed
git --version

# Check bash is available
bash --version
```

---

## Installation Methods

Choose the method that works best for you.

### Method 1: Automated Installation (Recommended)

Fastest and easiest way to install.

#### Step 1: Clone Repository

```bash
git clone https://github.com/your-username/AgentCrewAI.git
cd AgentCrewAI
```

Or using SSH (if you have SSH keys configured):

```bash
git clone git@github.com:your-username/AgentCrewAI.git
cd AgentCrewAI
```

#### Step 2: Run Install Script

```bash
bash scripts/install.sh
```

The script will:
- ✓ Check for existing agents
- ✓ Create `~/.claude/agents/` if needed
- ✓ Copy all 10 agents
- ✓ Verify installation
- ✓ Show next steps

#### Step 3: Verify

```bash
ls ~/.claude/agents/ | grep agent.md
```

Should output 10 agent files.

### Method 2: Manual Installation

For those who prefer manual control.

#### Step 1: Clone Repository

```bash
git clone https://github.com/your-username/AgentCrewAI.git
```

#### Step 2: Create Agents Directory

```bash
mkdir -p ~/.claude/agents
```

#### Step 3: Copy Agents

```bash
cp AgentCrewAI/agents/* ~/.claude/agents/
```

#### Step 4: Verify

```bash
ls -la ~/.claude/agents/ | grep agent
```

### Method 3: Download ZIP (No Git)

If you don't have git installed.

#### Step 1: Download

Visit: `https://github.com/your-username/AgentCrewAI`

Click: **Code** → **Download ZIP**

#### Step 2: Extract

```bash
unzip AgentCrewAI-main.zip
cd AgentCrewAI-main
```

#### Step 3: Copy Agents

```bash
mkdir -p ~/.claude/agents
cp agents/* ~/.claude/agents/
```

### Method 4: Development Installation

If you plan to modify agents or contribute.

#### Step 1: Clone with Depth

```bash
git clone --depth 1 https://github.com/your-username/AgentCrewAI.git ~/my-agentcrewai
cd ~/my-agentcrewai
```

#### Step 2: Install in Development Mode

```bash
# Option A: Symlink (agents stay in sync)
ln -s ~/my-agentcrewai/agents ~/.claude/agents/agentcrewai

# Option B: Copy (agents are independent)
cp agents/* ~/.claude/agents/
```

#### Step 3: Work on Agents

Edit agents in `agents/` directory and test in Claude Code.

When ready to contribute:

```bash
git add .
git commit -m "Add: [new feature or improvement]"
git push origin main
```

---

## Verification

After installation, verify everything is working.

### Check 1: Agents Installed

```bash
# List installed agents
ls -la ~/.claude/agents/ | grep agent.md

# Should show 10 agents:
# 00-broker-agent.md
# 01-requirements-agent.md
# 02-architecture-agent.md
# 03-infrastructure-agent.md
# 04-planning-agent.md
# 05-development-agent.md
# 06-testing-agent.md
# 07-cicd-agent.md
# 08-monitoring-agent.md
# 09-documentation-agent.md
```

### Check 2: Agent Content

```bash
# View an agent
head -20 ~/.claude/agents/00-broker-agent.md

# Should show agent definition with name, description, and system prompt
```

### Check 3: Test in Claude Code

1. Open Claude Code
2. Say: `"I'm starting a new project: test"`
3. Claude should ask about project type
4. Should recommend agent crew
5. Should create AGENT_CREW.md

If this works, installation is complete!

### Full Verification Script

```bash
#!/bin/bash

echo "Verifying AgentCrewAI Installation..."
echo ""

# Check agents directory exists
if [ ! -d ~/.claude/agents ]; then
    echo "✗ Agents directory not found"
    exit 1
fi
echo "✓ Agents directory exists"

# Count agents
AGENT_COUNT=$(find ~/.claude/agents -maxdepth 1 -name "*-agent.md" | wc -l)
echo "✓ Found $AGENT_COUNT agents"

# Check specific agents
for i in {0..9}; do
    AGENT_FILE="$HOME/.claude/agents/0$i-agent.md"
    if [ -f "$AGENT_FILE" ]; then
        AGENT_NAME=$(grep "^name:" "$AGENT_FILE" | cut -d: -f2 | xargs)
        echo "  ✓ Agent $i: $AGENT_NAME"
    fi
done

echo ""
echo "✓ Installation verified successfully!"
echo ""
echo "Next steps:"
echo "1. Read: AGENT_CREW_SYSTEM_QUICK_START.md"
echo "2. Try: 'I'm starting a new project: [idea]' in Claude Code"
```

Save as `verify.sh` and run:

```bash
bash verify.sh
```

---

## Troubleshooting

### Problem: "agents directory not found"

**Solution:**

```bash
# Create the directory
mkdir -p ~/.claude/agents

# Copy agents
cp AgentCrewAI/agents/* ~/.claude/agents/
```

### Problem: "Permission denied" during installation

**Solution:**

```bash
# Make scripts executable
chmod +x AgentCrewAI/scripts/install.sh

# Run with bash explicitly
bash AgentCrewAI/scripts/install.sh
```

### Problem: Git clone fails

**Solution:**

```bash
# Try HTTPS instead of SSH
git clone https://github.com/your-username/AgentCrewAI.git

# Or check your internet connection
ping github.com
```

### Problem: Agents not showing in Claude Code

**Solution:**

1. **Verify agents are installed:**
   ```bash
   ls -la ~/.claude/agents/ | wc -l
   ```

2. **Restart Claude Code** - Changes to agents directory may require restart

3. **Check ~/.claude.json** - Ensure agents path is correct:
   ```bash
   cat ~/.claude.json | grep -i agent
   ```

4. **Manual restart:** Close and reopen Claude Code

### Problem: "Command not found: bash"

**Solution:**

```bash
# Try with sh instead
sh AgentCrewAI/scripts/install.sh

# Or specify bash path
/bin/bash AgentCrewAI/scripts/install.sh
```

### Problem: Installation script fails halfway

**Solution:**

```bash
# Check what went wrong
bash AgentCrewAI/scripts/install.sh 2>&1 | tee install.log

# Review the log
cat install.log

# Try manual installation
cp AgentCrewAI/agents/* ~/.claude/agents/
```

### Problem: Windows-specific issues

**For Windows (Git Bash):**

```bash
# Make sure you're in Git Bash, not CMD
# Then use forward slashes
bash scripts/install.sh

# If still having issues, try:
bash -x scripts/install.sh  # Verbose output
```

**For Windows (WSL):**

```bash
# Use WSL terminal
wsl
bash scripts/install.sh
```

---

## Uninstall

If you need to remove AgentCrewAI:

### Automated Uninstall

```bash
cd AgentCrewAI
bash scripts/uninstall.sh
```

This will:
- ✓ List all agents to remove
- ✓ Ask for confirmation
- ✓ Remove agents from `~/.claude/agents/`
- ✓ Verify removal

### Manual Uninstall

```bash
# List agents before removing
ls ~/.claude/agents/*-agent.md

# Remove all AgentCrewAI agents
rm ~/.claude/agents/*-agent.md

# Verify removal
ls ~/.claude/agents/
```

### Partial Uninstall

If you only want to remove specific agents:

```bash
# Remove single agent
rm ~/.claude/agents/00-broker-agent.md

# Remove multiple agents
rm ~/.claude/agents/0{0,1,2,3,4}-agent.md
```

---

## Update

Keep AgentCrewAI updated with the latest agents.

### Automated Update

```bash
cd AgentCrewAI
git pull origin main
bash scripts/update.sh
```

This will:
- ✓ Pull latest changes from GitHub
- ✓ Show what will be updated
- ✓ Ask for confirmation
- ✓ Update only changed agents
- ✓ Verify updates

### Manual Update

```bash
cd AgentCrewAI
git pull origin main
cp agents/* ~/.claude/agents/
```

### Check for Updates

```bash
cd AgentCrewAI
git fetch origin
git status
```

If your local branch is behind `origin/main`, updates are available.

---

## Post-Installation

After successful installation:

### 1. Read the Quick Start Guide

```bash
cat docs/AGENT_CREW_SYSTEM_QUICK_START.md
```

### 2. Read the Main Guide

```bash
cat docs/CLAUDE_CODE_AGENT_CREW_GUIDE.md
```

### 3. Start Your First Project

In Claude Code:

```
I'm starting a new project: [your project description]
```

Claude will guide you through the rest.

### 4. (Optional) Copy Documentation to Home

```bash
cp docs/* ~/
```

This makes documentation easily accessible from home directory.

---

## Installation Directory Structure

After installation, you'll have:

```
~/.claude/agents/
├── 00-broker-agent.md
├── 01-requirements-agent.md
├── 02-architecture-agent.md
├── 03-infrastructure-agent.md
├── 04-planning-agent.md
├── 05-development-agent.md
├── 06-testing-agent.md
├── 07-cicd-agent.md
├── 08-monitoring-agent.md
└── 09-documentation-agent.md

~/AgentCrewAI/  (or wherever you cloned)
├── agents/       (same as above)
├── docs/         (documentation)
├── scripts/      (install/uninstall/update)
├── README.md     (this guide)
└── ...
```

---

## Getting Help

If you encounter issues:

1. **Check the FAQ** in README.md
2. **Review Troubleshooting** section above
3. **Create an issue** on GitHub
4. **Start a discussion** on GitHub
5. **Check documentation** in docs/ directory

---

## Next Steps

1. **Verify installation** using the verification steps above
2. **Read** `docs/AGENT_CREW_SYSTEM_QUICK_START.md`
3. **Try** creating your first project
4. **Share** AgentCrewAI with others!

---

**Version**: 1.0
**Last Updated**: November 12, 2025
**Status**: Production Ready ✅

🚀 You're all set! Start building with AgentCrewAI!

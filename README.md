# AgentCrewAI

**Intelligent Multi-Agent Coordination System for Claude Code**

Transform complex software development workflows into coordinated agent-driven execution. AgentCrewAI enables Claude to intelligently manage 10 specialized agents that work together seamlessly across all your projects.

## 🎯 What is AgentCrewAI?

AgentCrewAI is a complete framework for:
- **Coordinating 10 specialized agents** across your development workflow
- **Intelligently recommending agent crews** based on project type
- **Maintaining persistent project state** through structured documentation
- **Enabling seamless session recovery** without losing context
- **Providing flexible crew management** (add/remove agents anytime)

## 🚀 Quick Start

### Installation from GitHub

```bash
# 1. Clone the repository
git clone https://github.com/your-username/AgentCrewAI.git
cd AgentCrewAI

# 2. Run the installation script
bash scripts/install.sh

# 3. Verify installation
ls ~/.claude/agents/
```

Or manually:

```bash
# Copy agents to Claude's global agents directory
cp agents/* ~/.claude/agents/

# That's it! Agents are now available to all projects
```

### Usage: Start Your First Project

In Claude Code, simply say:

```
I'm starting a new project: [your project description]
```

Claude will:
1. Ask what type of project (feature, bug fix, infrastructure, etc.)
2. Recommend the right agent crew
3. Create AGENT_CREW.md for tracking
4. Start the first agent
5. Coordinate all agents throughout your project

### Usage: Continue Existing Project

```
Continue with [Project Name]
```

Claude will resume with full context restoration.

## 📦 What's Included

### 10 Specialized Agents

| # | Agent | Purpose |
|---|-------|---------|
| 0 | 🎛️ Broker | Orchestrates & monitors all agents |
| 1 | 🎯 Requirements | Gathers & analyzes requirements |
| 2 | 🏗️ Architecture | Designs system architecture |
| 3 | ⚙️ Infrastructure | Sets up environments & DevOps |
| 4 | 📋 Planning | Breaks down features into tasks |
| 5 | 💻 Development | Implements code |
| 6 | 🧪 Testing | Writes tests & QA |
| 7 | 🚀 CI/CD | Builds & deploys |
| 8 | 📊 Monitoring | Monitors production health |
| 9 | 📚 Documentation | Creates documentation |

### Documentation (1,850+ lines)

- **CLAUDE_CODE_AGENT_CREW_GUIDE.md** - Complete system guide
- **CLAUDE_AGENT_CREW_BEHAVIOR.md** - Claude behavior specifications
- **AGENT_CREW_TEMPLATE.md** - Project template for AGENT_CREW.md
- **AGENT_CREW_SYSTEM_INDEX.md** - Quick reference
- **AGENT_CREW_SYSTEM_QUICK_START.md** - Getting started guide
- **CLAUDE_CODE_SUBAGENTS_GUIDE.md** - Claude Code sub-agents reference

### 8 Pre-Designed Agent Crews

- **Full Development** (9 agents) - Complete workflow
- **Quick Development** (3 agents) - Fast bug fixes
- **Infrastructure** (4 agents) - DevOps & setup
- **Data Analysis** (5 agents) - Data-focused projects
- **Documentation** (2 agents) - Writing guides
- **Testing** (3 agents) - QA & quality
- **Optimization** (3 agents) - Performance improvements
- **Security** (2 agents) - Security audits

## 🎯 System Architecture

```
┌─────────────────────────────────────────────┐
│         User Request                         │
│  (New Project / Continue / Modify)          │
└────────────────────┬────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────┐
│    Claude Agent Crew Coordination            │
│  (CLAUDE_AGENT_CREW_BEHAVIOR.md)            │
└────────────────────┬────────────────────────┘
                     │
        ┌────────────┴──────────────┐
        │                           │
        ▼                           ▼
   ┌──────────────┐         ┌──────────────┐
   │AGENT_CREW.md │         │ 10 Agents    │
   │(Project)     │         │ (~/. claude/ │
   │ - Crew list  │         │  agents/)    │
   │ - Progress   │         │ - Global     │
   │ - History    │         │   Pool       │
   └──────────────┘         └──────────────┘
```

## 💡 Key Features

✅ **Intelligent Recommendation** - Claude analyzes project type and recommends appropriate crews
✅ **State Persistence** - AGENT_CREW.md tracks all progress and history
✅ **Flexible Management** - Add/remove/skip agents anytime
✅ **Agent Handoff** - Seamless coordination with context passing
✅ **Session Recovery** - Resume interrupted work with zero context loss
✅ **Global Availability** - All agents available to every project automatically
✅ **Comprehensive Documentation** - 1,850+ lines of guides and examples

## 📚 Documentation

| Document | Purpose | Lines |
|----------|---------|-------|
| CLAUDE_CODE_AGENT_CREW_GUIDE.md | Main system reference | 715 |
| CLAUDE_AGENT_CREW_BEHAVIOR.md | Claude behavior specs | 534 |
| AGENT_CREW_TEMPLATE.md | Project template | 254 |
| AGENT_CREW_SYSTEM_INDEX.md | Quick reference | 150 |
| AGENT_CREW_SYSTEM_QUICK_START.md | Getting started | 200 |
| CLAUDE_CODE_SUBAGENTS_GUIDE.md | Sub-agents reference | 526 |
| **Total** | | **2,379+** |

## 🔧 Installation Methods

### Method 1: Automated Installation (Recommended)

```bash
git clone https://github.com/your-username/AgentCrewAI.git
cd AgentCrewAI
bash scripts/install.sh
```

### Method 2: Manual Installation

```bash
# Copy all agent definitions to Claude's agents directory
cp agents/* ~/.claude/agents/

# Copy documentation to your home directory (optional)
cp docs/* ~/
```

### Method 3: Development Installation

```bash
# Clone to specific location
git clone https://github.com/your-username/AgentCrewAI.git ~/my-agents

# Create symlink
ln -s ~/my-agents/agents ~/.claude/agents/agentcrewai
```

## 🚀 Getting Started

### Step 1: Install

Choose one of the installation methods above.

### Step 2: Understand the System

Read the main guide:
```bash
cat docs/CLAUDE_CODE_AGENT_CREW_GUIDE.md
```

Or quick start:
```bash
cat docs/AGENT_CREW_SYSTEM_QUICK_START.md
```

### Step 3: Start Your First Project

In Claude Code:
```
I'm starting a new project: [your project idea]
```

### Step 4: Use Commands

**Start new project:**
```
I'm starting a new project: [description]
```

**Continue existing:**
```
Continue with [Project Name]
```

**Modify crew:**
```
Add [Agent name]
Remove [Agent name]
Skip [Agent name]
```

## 📖 Example Workflows

### Workflow 1: New Feature Development

```
User: "I'm starting a new project: Add user authentication"

Claude:
  ✓ Asks project type → Feature Development
  ✓ Recommends crew → 9 agents (Full Development)
  ✓ Creates AGENT_CREW.md
  ✓ Starts Requirements Agent
  ✓ Flows through: Requirements → Architecture → Infrastructure
    → Planning → Development → Testing → CI/CD → Monitoring → Docs
```

### Workflow 2: Quick Bug Fix

```
User: "I'm starting a new project: Fix login bug"

Claude:
  ✓ Asks project type → Bug Fix
  ✓ Recommends crew → 3 agents (Quick Development)
  ✓ Creates AGENT_CREW.md
  ✓ Flows through: Planning → Development → Testing
```

### Workflow 3: Resume Project

```
User: "Continue with API authentication service"

Claude:
  ✓ Finds AGENT_CREW.md
  ✓ Shows current crew & progress
  ✓ Displays completed agents
  ✓ Resumes with next pending agent
```

### Workflow 4: Modify Crew

```
User: "Add Monitoring Agent to crew"

Claude:
  ✓ Updates AGENT_CREW.md
  ✓ Adds Monitoring Agent
  ✓ Continues with modified crew
```

## 🔄 Agent Crew Workflow

### New Project Workflow

```
1. User says: "I'm starting a new project: [description]"
2. Claude asks: "What type of project?"
3. Claude recommends: "I recommend these agents..."
4. Creates: AGENT_CREW.md
5. Starts: First agent from recommended crew
6. Updates: AGENT_CREW.md as agents complete
```

### Continue Project Workflow

```
1. User says: "Continue with [Project Name]"
2. Claude finds: AGENT_CREW.md
3. Shows: Current crew & progress
4. Asks: "Want to modify the crew?"
5. Resumes: From where you left off
6. Updates: AGENT_CREW.md with new progress
```

### Modify Crew Workflow

```
1. User says: "Add [Agent name]" or "Remove [Agent name]"
2. Claude updates: AGENT_CREW.md immediately
3. Adjusts: Workflow if needed
4. Continues: With modified crew
```

## 📂 Directory Structure

```
AgentCrewAI/
├── agents/                          # Agent definitions
│   ├── 00-broker-agent.md
│   ├── 01-requirements-agent.md
│   ├── 02-architecture-agent.md
│   ├── 03-infrastructure-agent.md
│   ├── 04-planning-agent.md
│   ├── 05-development-agent.md
│   ├── 06-testing-agent.md
│   ├── 07-cicd-agent.md
│   ├── 08-monitoring-agent.md
│   └── 09-documentation-agent.md
│
├── docs/                            # Documentation
│   ├── CLAUDE_CODE_AGENT_CREW_GUIDE.md
│   ├── CLAUDE_AGENT_CREW_BEHAVIOR.md
│   ├── AGENT_CREW_TEMPLATE.md
│   ├── AGENT_CREW_SYSTEM_INDEX.md
│   ├── AGENT_CREW_SYSTEM_QUICK_START.md
│   ├── CLAUDE_CODE_SUBAGENTS_GUIDE.md
│   └── GLOBAL_AGENTS_POOL_README.md
│
├── templates/                       # Project templates
│   └── AGENT_CREW.md (example)
│
├── guides/                          # Usage guides
│   └── (to be added)
│
├── examples/                        # Example projects
│   └── (to be added)
│
├── scripts/                         # Installation scripts
│   ├── install.sh
│   ├── uninstall.sh
│   └── update.sh
│
├── README.md                        # This file
├── LICENSE                          # License
└── INSTALLATION.md                  # Detailed installation guide
```

## 🔧 Scripts

### install.sh
Automatically installs agents to `~/.claude/agents/`

```bash
bash scripts/install.sh
```

### uninstall.sh
Removes agents from `~/.claude/agents/`

```bash
bash scripts/uninstall.sh
```

### update.sh
Updates existing agents

```bash
bash scripts/update.sh
```

## 📊 System Statistics

- **Agents**: 10 specialized agents
- **Documentation**: 2,379+ lines
- **Documentation Files**: 8 files
- **Pre-designed Crews**: 8 templates
- **Claude Scenarios**: 6 defined behaviors
- **Total Size**: ~150KB

## 🔄 Integration Points

AgentCrewAI integrates with:
- **Claude Code**: Works with any Claude Code installation
- **Local Projects**: Creates AGENT_CREW.md in any project
- **Git**: Full git integration for version control
- **Claude Code Sub-Agents**: Compatible with `/agents` menu

## 🎓 Learning Resources

1. **Start Here**: `docs/AGENT_CREW_SYSTEM_QUICK_START.md`
2. **Deep Dive**: `docs/CLAUDE_CODE_AGENT_CREW_GUIDE.md`
3. **Technical**: `docs/CLAUDE_AGENT_CREW_BEHAVIOR.md`
4. **Reference**: `docs/AGENT_CREW_SYSTEM_INDEX.md`

## ❓ FAQ

**Q: Do I need to do anything per-project?**
A: No! Agents are global. Just say "new project" and Claude handles everything.

**Q: Can I use only some agents?**
A: Yes! Claude recommends crews based on project type. You can customize anytime.

**Q: What if I quit mid-project?**
A: No problem! AGENT_CREW.md saves your state. Use "Continue with [Project]" to resume.

**Q: Can I add my own agents?**
A: Yes! Add new agent files to `~/.claude/agents/` or the agents/ directory.

**Q: Is this only for Claude Code?**
A: Yes, it's designed specifically for Claude Code's agent system.

## 🤝 Contributing

Contributions welcome! Feel free to:
- Improve documentation
- Create new agents
- Add new example crews
- Enhance scripts

See CONTRIBUTING.md for details.

## 📄 License

MIT License - See LICENSE file for details.

## 🎯 Next Steps

1. **Install**: Follow the installation instructions above
2. **Read**: Start with `docs/AGENT_CREW_SYSTEM_QUICK_START.md`
3. **Try**: Create your first project with "I'm starting a new project"
4. **Share**: Tell others about AgentCrewAI!

## 📞 Support

- **Issues**: Create an issue on GitHub
- **Discussions**: Start a discussion on GitHub
- **Documentation**: See docs/ directory

---

**Version**: 1.0
**Last Updated**: November 12, 2025
**Status**: Production Ready ✅

Built with ❤️ for Claude Code developers.

🚀 **Transform your workflow with intelligent agent coordination!**

# Claude Code - Agent Crew Management Guide

**Version**: 2.0 - Agent Crew System
**Date**: November 12, 2025
**Purpose**: Coordinate 10 global agents for project development workflows

---

## 🎯 Overview

This guide explains how to use the **Agent Crew System** - a structured approach to coordinating the 10 global agents for project work.

### The 10 Global Agents Available

```
🎛️  Broker Agent           → Orchestrates & monitors all agents
🎯 Requirements Agent      → Gathers & analyzes requirements
🏗️ Architecture Agent      → Designs system architecture
⚙️ Infrastructure Agent    → Sets up environments & DevOps
📋 Planning Agent          → Manages projects & planning
💻 Development Agent       → Implements code & features
🧪 Testing Agent           → Quality assurance & validation
🚀 CI/CD Agent             → Builds & deploys
📊 Monitoring Agent        → Watches production health
📚 Documentation Agent     → Creates documentation
```

---

## 📋 Agent Crew System

### What is an Agent Crew?

An **Agent Crew** is a subset of the 10 global agents selected for a specific project based on its needs.

### Example Crews

**Full Development Crew** (9 agents)
```
Requirements → Architecture → Infrastructure → Planning
→ Development → Testing → CI/CD → Monitoring → Documentation
(Skip Broker unless coordination needed)
```

**Quick Development Crew** (3 agents)
```
Planning → Development → Testing
(Minimal workflow for simple tasks)
```

**Infrastructure Crew** (4 agents)
```
Architecture → Infrastructure → Testing → CI/CD
(For infrastructure/DevOps work)
```

**Data Science Crew** (5 agents)
```
Requirements → Planning → Development → Testing → Monitoring
(Optimized for data analysis projects)
```

---

## 🚀 Project Startup: Agent Crew Selection

When you start a new project, Claude should:

### 1. Ask: What type of project is this?

Options:
- New feature development
- Bug fix/maintenance
- Infrastructure setup
- Data analysis
- Documentation/writing
- Performance optimization
- Other (specify)

### 2. Recommend Agent Crew

Based on project type, recommend a crew. Example output:

```
🎯 AGENT CREW RECOMMENDATION

Project Type: New feature development

Recommended Crew:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ 🎯 Requirements Agent    - Gather & analyze requirements
✅ 🏗️ Architecture Agent     - Design the solution
✅ ⚙️ Infrastructure Agent   - Setup environment
✅ 📋 Planning Agent        - Break down tasks
✅ 💻 Development Agent     - Implement features
✅ 🧪 Testing Agent         - Quality assurance
✅ 🚀 CI/CD Agent           - Build & deployment
✅ 📊 Monitoring Agent      - Monitor health
✅ 📚 Documentation Agent   - Write documentation
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Agents Not in Crew:
⭕ 🎛️ Broker Agent - Only use if complex coordination needed

Selected Crew: 9 agents

❓ Would you like to:
  1. Use this crew as-is
  2. Add/remove agents
  3. See crew details
```

### 3. Document Agent Crew

Create/update `AGENT_CREW.md` in the project:

```markdown
# Agent Crew for [Project Name]

## Project Info
- **Type**: [Project type]
- **Started**: [Date]
- **Last Updated**: [Date]

## Active Agent Crew

### Selected Agents (9)
✅ 🎯 Requirements Agent
✅ 🏗️ Architecture Agent
✅ ⚙️ Infrastructure Agent
✅ 📋 Planning Agent
✅ 💻 Development Agent
✅ 🧪 Testing Agent
✅ 🚀 CI/CD Agent
✅ 📊 Monitoring Agent
✅ 📚 Documentation Agent

### Standby Agents (1)
⭕ 🎛️ Broker Agent - Use only for coordination

## Crew Workflow

```
Requirements → Architecture → Infrastructure → Planning
→ Development → Testing → CI/CD → Monitoring → Documentation
```

## Notes
- This crew was selected for new feature development
- Focus on systematic workflow from requirements to deployment
- Broker Agent available if workflow coordination needed
```

---

## 📂 Project Continuation: Agent Crew Review

When resuming an existing project, Claude should:

### 1. Check Existing Agent Crew

Look for `AGENT_CREW.md` in the project root:

```
Found Agent Crew for [Project Name]:

🎯 CURRENT AGENT CREW
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ 🎯 Requirements Agent
✅ 🏗️ Architecture Agent
✅ ⚙️ Infrastructure Agent
✅ 📋 Planning Agent
✅ 💻 Development Agent
✅ 🧪 Testing Agent
✅ 🚀 CI/CD Agent
✅ 📊 Monitoring Agent
✅ 📚 Documentation Agent

Standby: 🎛️ Broker Agent

Current Status: [Last activity, ongoing work]
```

### 2. Ask: Modify Agent Crew?

```
❓ Would you like to:
  1. Continue with current crew
  2. Add new agents to crew
  3. Remove agents from crew
  4. Replace crew entirely
  5. View crew details
```

### 3. Handle Agent Modifications

If user wants to modify:

**Add agents**:
```
New agent added: 🎛️ Broker Agent (for complex coordination)

Updated Crew: 10 agents
```

**Remove agents**:
```
Agent removed: 📚 Documentation Agent (handle docs later)

Updated Crew: 8 agents
```

**Replace crew**:
```
Replacing crew for new project type...
Old Crew: Full Development (9 agents)
New Crew: Quick Development (3 agents)
```

---

## 🔄 Agent Crew Workflow Template

Once crew is selected, provide workflow summary:

```
╔═══════════════════════════════════════════════════════════════╗
║          AGENT CREW WORKFLOW - [Project Name]                ║
╚═══════════════════════════════════════════════════════════════╝

🎯 CURRENT AGENT CREW: [N agents]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✅ 🎯 Requirements Agent
✅ 🏗️ Architecture Agent
✅ ⚙️ Infrastructure Agent
✅ 📋 Planning Agent
✅ 💻 Development Agent
✅ 🧪 Testing Agent
✅ 🚀 CI/CD Agent
✅ 📊 Monitoring Agent
✅ 📚 Documentation Agent
⭕ 🎛️ Broker Agent (standby)

🔄 WORKFLOW FLOW
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1️⃣  🎯 Requirements Agent
   ├─ Task: [Gather requirements]
   └─ Delivers: [Requirements doc]

2️⃣  🏗️ Architecture Agent
   ├─ Task: [Design architecture]
   └─ Delivers: [Architecture doc]

3️⃣  ⚙️ Infrastructure Agent
   ├─ Task: [Setup environment]
   └─ Delivers: [Docker setup, configs]

4️⃣  📋 Planning Agent
   ├─ Task: [Break down tasks]
   └─ Delivers: [Task breakdown, roadmap]

5️⃣  💻 Development Agent
   ├─ Task: [Implement features]
   └─ Delivers: [Code, commits]

6️⃣  🧪 Testing Agent
   ├─ Task: [Quality assurance]
   └─ Delivers: [Tests, coverage reports]

7️⃣  🚀 CI/CD Agent
   ├─ Task: [Build & deploy]
   └─ Delivers: [Builds, deployment]

8️⃣  📊 Monitoring Agent
   ├─ Task: [Monitor health]
   └─ Delivers: [Metrics, alerts]

9️⃣  📚 Documentation Agent
   ├─ Task: [Create documentation]
   └─ Delivers: [Docs, guides, API refs]

📊 CURRENT STATUS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Active Agent: [Currently working]
Last Step Completed: [What was done]
Next Step: [What's coming]

❓ Next Action:
  1. Continue to next agent
  2. Modify crew
  3. Skip to specific agent
  4. Review crew details
```

---

## 💼 Agent Handoff Protocol

When one agent completes and hands off to next:

```
✨ [Current Agent] - Task Completed
📦 Deliverables: [What was created]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

➡️  Calling [Next Agent]
📋 Next Task: [Description]
🔗 Context: [Important information]

Progress: [X of Y agents completed]
```

---

## 📝 Agent Crew File Format

### Location
```
[project-root]/AGENT_CREW.md
```

### Content Structure

```markdown
# Agent Crew - [Project Name]

## Project Information
- **Name**: [Project name]
- **Type**: [Feature dev / Bug fix / Infrastructure / etc]
- **Started**: [Date]
- **Last Updated**: [Date]

## Active Agent Crew

### In Crew ✅
- [ ] 🎯 Requirements Agent
- [ ] 🏗️ Architecture Agent
- [ ] ⚙️ Infrastructure Agent
- [ ] 📋 Planning Agent
- [ ] 💻 Development Agent
- [ ] 🧪 Testing Agent
- [ ] 🚀 CI/CD Agent
- [ ] 📊 Monitoring Agent
- [ ] 📚 Documentation Agent

### Standby ⭕
- [ ] 🎛️ Broker Agent

## Workflow

[Current workflow diagram/description]

## Progress

### Completed ✅
- [Completed agent 1]
- [Completed agent 2]

### Current 🔄
- [Currently working agent]

### Pending ⏳
- [Future agent 1]
- [Future agent 2]

## Notes
[Any important notes about the crew or workflow]
```

---

## 🎯 Project Type → Recommended Crew Mapping

### New Feature Development
**Agents**: 9 (All except Broker)
**Workflow**: Requirements → Architecture → Infrastructure → Planning → Development → Testing → CI/CD → Monitoring → Documentation
**Duration**: Days to weeks
**Complexity**: High

### Bug Fix / Maintenance
**Agents**: 3 (Planning → Development → Testing)
**Workflow**: Planning → Development → Testing
**Duration**: Hours to days
**Complexity**: Low

### Infrastructure Setup
**Agents**: 4 (Architecture → Infrastructure → Testing → CI/CD)
**Workflow**: Architecture → Infrastructure → Testing → CI/CD
**Duration**: 1-3 days
**Complexity**: Medium-High

### Data Analysis
**Agents**: 5 (Requirements → Planning → Development → Testing → Monitoring)
**Workflow**: Requirements → Planning → Development → Testing → Monitoring
**Duration**: Days
**Complexity**: Medium

### Documentation Update
**Agents**: 1 (Documentation)
**Workflow**: Documentation
**Duration**: Hours
**Complexity**: Low

### Performance Optimization
**Agents**: 3 (Planning → Development → Monitoring)
**Workflow**: Planning → Development → Monitoring
**Duration**: 1-3 days
**Complexity**: Medium

### Security Review
**Agents**: 3 (Planning → Development → Testing)
**Workflow**: Planning → Development → Testing
**Duration**: 1-2 days
**Complexity**: High

### Complex Multi-System Work
**Agents**: 10 (All including Broker)
**Workflow**: Broker orchestrates all agents
**Duration**: Weeks
**Complexity**: Very High

---

## 🔍 Claude's Behavior: New Project

When user says "new project" or "I'm starting a new project":

### Step 1: Confirm Project Type
```
🆕 NEW PROJECT DETECTED

❓ What type of project is this?
  1️⃣  New feature development
  2️⃣  Bug fix / Maintenance
  3️⃣  Infrastructure setup
  4️⃣  Data analysis
  5️⃣  Documentation
  6️⃣  Performance optimization
  7️⃣  Security review
  8️⃣  Other (please specify)

Please select (1-8):
```

### Step 2: Recommend Agent Crew
```
🎯 RECOMMENDED AGENT CREW
For: [Project type]

Suggested Crew:
✅ [Agent 1]
✅ [Agent 2]
✅ [Agent 3]
...

This crew covers: [What they'll do]

❓ Proceed with recommended crew? (yes/no/modify)
```

### Step 3: Create Agent Crew File
```
✅ Creating AGENT_CREW.md...

Agent Crew established:
- Crew Size: [N agents]
- Workflow: [Description]
- Ready to start: [First agent]
```

### Step 4: Start First Agent
```
🎛️ STARTING AGENT CREW

First Agent: [Agent name]

📋 Task: [What the first agent should do]

✅ Ready to proceed with [First Agent]?
```

---

## 🔄 Claude's Behavior: Continue Project

When user says "continue project" or "resume project":

### Step 1: Detect Project
```
🔄 PROJECT DETECTED

Project: [Project name]
Last updated: [Date/time]
Status: [Last agent / current progress]
```

### Step 2: Display Current Agent Crew
```
🎯 CURRENT AGENT CREW

Active Crew: [N agents]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ 🎯 Requirements Agent
✅ 🏗️ Architecture Agent
...
⭕ 🎛️ Broker Agent (standby)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### Step 3: Show Progress
```
📊 PROJECT PROGRESS

Completed ✅:
- 🎯 Requirements Agent
- 🏗️ Architecture Agent

Current 🔄:
- 📋 Planning Agent (IN PROGRESS)

Remaining ⏳:
- 💻 Development Agent
- 🧪 Testing Agent
- 🚀 CI/CD Agent
- 📊 Monitoring Agent
- 📚 Documentation Agent

Last Activity: [Description]
```

### Step 4: Ask About Agent Modifications
```
❓ Agent Crew Options:

1. Continue with current crew (Planning Agent next)
2. Add agents to crew
3. Remove agents from crew
4. Skip agents
5. Modify workflow
6. View crew details

Select option (1-6):
```

### Step 5: Resume Work
```
✅ Resuming with current crew...

Next Agent: [Agent name]
Next Task: [Description]

Ready to continue?
```

---

## 🛠️ Managing Agent Crew Over Time

### Add Agent During Project
```
Adding agent to crew...

Current crew: 9 agents
New crew: 10 agents

Added: 🎛️ Broker Agent
Reason: Complex coordination needed

Updated workflow: Broker orchestrates all
```

### Remove Agent During Project
```
Removing agent from crew...

Current crew: 9 agents
New crew: 8 agents

Removed: 📚 Documentation Agent
Reason: Will handle docs later

Updated crew saved to AGENT_CREW.md
```

### Skip Agent
```
Skipping agent in current workflow...

Agent: 🧪 Testing Agent
Reason: [User's reason]

Workflow: Development → CI/CD (skipping Testing)

Proceed? (yes/no)
```

---

## 📋 Agent Crew Templates by Industry

### Web Application Project
```
Requirements → Architecture → Infrastructure → Planning
→ Development → Testing → CI/CD → Monitoring → Documentation
(All 9 agents)
```

### Data Pipeline Project
```
Requirements → Planning → Development → Testing → Monitoring
(5 agents - focused on data)
```

### DevOps/Infrastructure Project
```
Architecture → Infrastructure → Testing → CI/CD → Monitoring
(5 agents - focused on ops)
```

### API Service Project
```
Requirements → Architecture → Development → Testing → CI/CD
→ Documentation
(6 agents - focused on API)
```

### Machine Learning Project
```
Requirements → Planning → Development → Testing → Monitoring
(5 agents - ML-specific)
```

---

## 💾 Persistence and Recovery

### Session File: `AGENT_CREW.md`
- **Location**: Project root
- **Updated**: After each agent completes
- **Contains**: Current crew, progress, notes
- **Used for**: Recovering project state

### What Gets Saved
```
✅ Agent crew composition
✅ Workflow sequence
✅ Completed agents
✅ Current agent
✅ Pending agents
✅ Progress notes
✅ Important decisions
```

### Session Recovery
```
1. Check git status
2. Read AGENT_CREW.md
3. Identify current agent
4. Resume from that agent
5. Continue workflow
```

---

## 🎯 Quick Reference

### New Project Command
```
"I'm starting a new project: [Project type]"
→ Claude asks for details
→ Recommends crew
→ Creates AGENT_CREW.md
→ Starts first agent
```

### Continue Project Command
```
"Continue with [Project name]"
→ Claude finds AGENT_CREW.md
→ Shows current crew
→ Shows progress
→ Asks about modifications
→ Resumes work
```

### Modify Crew Command
```
"Add [Agent name] to crew"
"Remove [Agent name] from crew"
"Skip [Agent name] for now"
→ Claude updates crew
→ Saves changes to AGENT_CREW.md
→ Continues with updated crew
```

---

## 📚 Related Files

See also:
- `AGENT_CREW.md` - Project-specific crew file
- `WORKING_ON.md` - Session tracking
- `claude.md` - Project workflow guidelines
- `.claude/agents/` - 10 agent definitions

---

**Version**: 2.0 - Agent Crew System
**Last Updated**: November 12, 2025
**Status**: Ready to use

🚀 Ready to start using Agent Crews!

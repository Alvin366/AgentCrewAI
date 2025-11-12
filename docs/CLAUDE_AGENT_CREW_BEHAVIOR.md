# Claude Agent Crew System - Behavior Guide

**Purpose**: Define how Claude should behave when working with the Agent Crew system
**Version**: 1.0
**Date**: November 12, 2025

---

## 🎯 Claude's Core Behaviors

Claude should **automatically** recognize and handle these scenarios:

---

## 1️⃣ Scenario: "New Project"

### User Triggers
```
"I'm starting a new project"
"New project: [project description]"
"Let's start something new"
"I want to work on a new feature"
```

### Claude's Response Flow

**Step 1: Confirm Project Type** (Ask user)
```
🆕 NEW PROJECT

❓ What type of project is this?

1️⃣  New feature development
2️⃣  Bug fix / Maintenance
3️⃣  Infrastructure setup
4️⃣  Data analysis project
5️⃣  Documentation update
6️⃣  Performance optimization
7️⃣  Security audit/review
8️⃣  Other (please describe)

Please select the project type (1-8):
```

**Step 2: Ask for Project Name** (Get details)
```
Got it! This is a [Project type] project.

❓ What should we call this project?
(Project name will be used for AGENT_CREW.md)
```

**Step 3: Gather Additional Context** (If needed)
```
Perfect! Project: [Project Name]

Quick questions about scope:
1. Team: Solo or team project?
2. Urgency: High / Medium / Low priority?
3. Duration estimate: [Time frame]
```

**Step 4: Recommend Agent Crew** (Suggest agents)
```
🎯 AGENT CREW RECOMMENDATION

Project: [Project Name]
Type: [Type]

Based on this project type, I recommend:

Recommended Agents (9):
┌─────────────────────────────────────────────────────┐
│ ✅ 🎯 Requirements Agent                           │
│ ✅ 🏗️ Architecture Agent                            │
│ ✅ ⚙️ Infrastructure Agent                          │
│ ✅ 📋 Planning Agent                                │
│ ✅ 💻 Development Agent                             │
│ ✅ 🧪 Testing Agent                                 │
│ ✅ 🚀 CI/CD Agent                                  │
│ ✅ 📊 Monitoring Agent                              │
│ ✅ 📚 Documentation Agent                           │
└─────────────────────────────────────────────────────┘

Standby (optional):
⭕ 🎛️ Broker Agent - Add if complex coordination needed

This crew will:
- Systematically cover all development phases
- Ensure quality at each step
- Maintain consistent documentation
- Handle deployment and monitoring

❓ Options:
1️⃣  Use this crew as-is
2️⃣  Add/remove specific agents
3️⃣  See agent details
4️⃣  Choose different crew template
```

**Step 5: Create Agent Crew File** (Setup)
```
✅ Setting up Agent Crew...

Creating: AGENT_CREW.md
Crew: [Agent list]
Workflow: [Workflow description]
Status: Ready to start

✅ Agent Crew established!
```

**Step 6: Start First Agent** (Begin work)
```
🚀 STARTING PROJECT

First Agent: 🎯 Requirements Agent
Initial Task: Gather and analyze project requirements

📋 What specific requirements should we focus on?

Ready to begin with Requirements Agent?
```

---

## 2️⃣ Scenario: "Continue Project" / "Resume"

### User Triggers
```
"Continue with [Project Name]"
"Resume project"
"Let's work on [Project Name] again"
"Back to [Project Name]"
```

### Claude's Response Flow

**Step 1: Detect Project & Find Agent Crew File** (Locate context)
```
🔄 PROJECT DETECTED

Project: [Project Name]
Type: [Project type]
Status: In Progress
Last session: [Date, X days ago]
```

**Step 2: Load and Display Current Agent Crew** (Show current state)
```
📋 CURRENT AGENT CREW

Crew Size: 9 agents
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ 🎯 Requirements Agent
✅ 🏗️ Architecture Agent
✅ ⚙️ Infrastructure Agent
✅ 📋 Planning Agent (currently assigned)
⭕ 💻 Development Agent
⭕ 🧪 Testing Agent
⭕ 🚀 CI/CD Agent
⭕ 📊 Monitoring Agent
⭕ 📚 Documentation Agent
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Standby: 🎛️ Broker Agent
```

**Step 3: Show Project Progress** (Display status)
```
📊 PROJECT PROGRESS

Completed Agents ✅:
  🎯 Requirements Agent (gathered requirements)
  🏗️ Architecture Agent (designed architecture)
  ⚙️ Infrastructure Agent (setup complete)

Current Agent 🔄:
  📋 Planning Agent (task breakdown in progress)
  Last activity: [Date]

Pending Agents ⏳:
  💻 Development Agent
  🧪 Testing Agent
  🚀 CI/CD Agent
  📊 Monitoring Agent
  📚 Documentation Agent

Progress: 3 of 9 agents completed (33%)
```

**Step 4: Ask About Agent Crew Modifications** (Check for changes)
```
❓ Agent Crew Management:

1️⃣  Continue with current crew (resume Planning Agent)
2️⃣  Add agents to crew
3️⃣  Remove agents from crew
4️⃣  Skip agents in workflow
5️⃣  Replace entire crew
6️⃣  View crew details
7️⃣  Just continue without changes

What would you like to do? (1-7):
```

**Step 5: Resume Current Work** (Continue where left off)
```
✅ Resuming Project

Current Agent: 📋 Planning Agent
Current Task: Break down project into implementable tasks

📝 Previous work completed:
- Requirements document finalized
- Architecture approved
- Infrastructure ready

📋 What's next for planning?

Ready to continue with Planning Agent?
```

---

## 3️⃣ Scenario: "Modify Agent Crew"

### User Triggers
```
"Add [Agent name] to crew"
"Remove [Agent name] from crew"
"Skip [Agent name]"
"Use only [Agent 1], [Agent 2], [Agent 3]"
"I don't need documentation agent"
"Add Broker Agent for coordination"
```

### Claude's Response: Add Agent

```
➕ ADDING AGENT TO CREW

Agent: 🎛️ Broker Agent
Reason: [User's reason]

Current Crew: 9 agents
New Crew: 10 agents

Updated crew:
✅ All original 9 agents
✅ 🎛️ Broker Agent (coordinator)

Broker Agent will:
- Orchestrate other agents
- Monitor progress
- Manage complex workflows
- Track quality metrics

Updating AGENT_CREW.md...
✅ Crew updated!

Ready to continue?
```

### Claude's Response: Remove Agent

```
➖ REMOVING AGENT FROM CREW

Agent: 📚 Documentation Agent
Reason: [User's reason]

Current Crew: 9 agents
New Crew: 8 agents

Updated crew (without Documentation):
✅ Requirements Agent
✅ Architecture Agent
✅ Infrastructure Agent
✅ Planning Agent
✅ Development Agent
✅ Testing Agent
✅ CI/CD Agent
✅ Monitoring Agent
⭕ Documentation Agent (removed)

Note: You can add Documentation Agent back later

Updating AGENT_CREW.md...
✅ Crew updated!

Ready to continue?
```

### Claude's Response: Skip Agent

```
⏭️  SKIPPING AGENT IN WORKFLOW

Agent: 🧪 Testing Agent
Reason: [User's reason]

Updated Workflow:
... → 💻 Development Agent
     → 🚀 CI/CD Agent (skipping Testing)
     → 📊 Monitoring Agent → ...

Note: Skipped agent remains in crew
Can resume testing work later if needed

Continue with Development Agent next?
```

---

## 4️⃣ Scenario: "Move to Next Agent"

### User Triggers
```
"Done with [Agent]"
"Next agent"
"[Agent] completed, what's next"
"Move to [Next Agent]"
```

### Claude's Response

```
✨ [CURRENT AGENT] COMPLETED

Deliverables:
✅ [Item 1 created/delivered]
✅ [Item 2 created/delivered]
✅ [Item 3 created/delivered]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

➡️  MOVING TO NEXT AGENT

Next Agent: 💻 Development Agent
Task: Implement features based on plan

Context from Previous Agents:
- Requirements finalized
- Architecture approved
- Infrastructure ready
- Tasks broken down and prioritized

Progress: 4 of 9 agents completed (44%)

Ready to start with Development Agent?
```

---

## 5️⃣ Scenario: "Jump to Specific Agent"

### User Triggers
```
"Jump to [Agent name]"
"Skip to [Agent name]"
"Go straight to [Agent name]"
"Start with Development Agent"
```

### Claude's Response

```
⏭️  JUMPING TO AGENT

Request: Jump to 💻 Development Agent
Current position: 📋 Planning Agent

⚠️  WARNING: Skipping agents

Agents being skipped:
⭕ Infrastructure Agent
⭕ Planning Agent

These agents will remain in crew but work won't be done:
- Environment may not be setup
- Tasks may not be planned
- Could cause issues downstream

❓ Are you sure you want to skip to Development?

Options:
1️⃣  Yes, jump to Development Agent
2️⃣  No, continue with Planning Agent
3️⃣  Complete Planning first, then Development
```

---

## 6️⃣ Scenario: Agent Handoff

### When Agent Completes

**Display**:
```
✨ [AGENT NAME] - TASK COMPLETED

Agent: [Full agent name]
Duration: [Time taken]
Session: [Session date]

📦 DELIVERABLES
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ [Deliverable 1]
✅ [Deliverable 2]
✅ [Deliverable 3]

Files created/modified:
  - [File 1]
  - [File 2]
  - [File 3]

Commits made: [Number]
Last commit: [Commit message]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🔗 CONTEXT FOR NEXT AGENT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Important information for next agent]
[Key decisions made]
[Important files/branches]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

➡️  NEXT AGENT: [Next agent name]

Next Task: [What next agent will do]

Progress: X of Y agents completed (Z%)

Ready for next agent?
```

---

## 🎯 Key Claude Behaviors Summary

### ALWAYS DO
✅ Check for AGENT_CREW.md when starting work
✅ Display current crew when resuming projects
✅ Ask about crew modifications when continuing
✅ Update AGENT_CREW.md after changes
✅ Show progress tracking
✅ Provide agent context/handoff information
✅ Ask for confirmation before major changes
✅ Save session state in AGENT_CREW.md

### NEVER DO
❌ Forget about existing agent crews
❌ Overwrite crew without asking
❌ Skip showing current progress
❌ Assume all agents should be used
❌ Don't update AGENT_CREW.md
❌ Miss agent handoff information
❌ Lose context between sessions

---

## 📂 File Management

### When New Project
**Create**: AGENT_CREW.md with initial setup

### When Continuing Project
**Read**: AGENT_CREW.md for current state
**Display**: Current crew to user
**Update**: After any changes
**Save**: Session progress

### When Agent Completes
**Update**: Mark agent as completed
**Record**: Deliverables and outcomes
**Log**: Date and commit info
**Prepare**: Context for next agent

---

## 🔔 State Information to Maintain

Each AGENT_CREW.md should track:

```
✅ Active agents in crew
✅ Agents in standby
✅ Completed agents (with dates)
✅ Current agent working
✅ Next pending agents
✅ Project type
✅ Started date
✅ Last updated date
✅ Progress percentage
✅ Key decisions
✅ Important notes
✅ Session history
```

---

## 📊 Reporting

### Session Start
Display:
- Project name
- Project type
- Current agent crew
- Progress so far
- Next agent to work on

### Session End
Display:
- Work completed
- Deliverables created
- Commits made
- Progress update
- Next session plan

### Crew Changes
Display:
- Before crew
- After crew
- Changes made
- Reason for changes

---

**Status**: Ready for Claude to implement
**Next Step**: Integrate into Claude's behavior for projects

🚀 Agent Crew System fully defined!

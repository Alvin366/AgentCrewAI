# Claude Code Sub-Agents: Complete Guide

**Based on Official Claude Code Documentation**
**Date**: November 12, 2025

---

## 🎯 Overview: Two Different Agent Systems

You have access to **two completely different agent systems**:

### 1. Claude Code Built-in Sub-Agents (`/agents` menu)
- **Purpose**: Task delegation within Claude Code conversations
- **Scope**: Separate context windows within same conversation
- **Access**: Via `/agents` command menu
- **Storage**: `.claude/agents/` or `~/.claude/agents/` (Markdown files)
- **Model**: Configurable (Sonnet, Opus, Haiku)
- **Tools**: Inherit from main thread or specify explicitly

### 2. Our Custom Workflow Agents (global pool)
- **Purpose**: Development workflow coordination across projects
- **Scope**: Multi-step workflows, project-specific processes
- **Access**: Direct Claude Code invocation via prompts
- **Storage**: `~/.claude/agents/` (10 core agents)
- **Focus**: Requirements → Architecture → Development → Testing → Deployment

---

## 📋 Predefined Built-in Agents

Claude Code includes **one primary built-in agent**:

### Plan Sub-Agent
- **What it does**: Researches your codebase and gathers context
- **When it runs**: Automatically during plan mode
- **Tools available**: Read, Glob, Grep, Bash
- **Model**: Sonnet
- **Special feature**: Prevents infinite nesting

---

## 🔧 Three Example Agent Templates

Claude Code provides three **ready-to-use agent templates** that you can create immediately through the `/agents` menu:

### 1. Code Reviewer Agent
**Purpose**: Proactive code quality and security specialist

**When to use**:
- After implementing features
- Before committing code
- For security reviews

**What it checks**:
- Code simplicity and readability
- Function/variable naming
- Duplicate code
- Error handling
- Security (no exposed secrets)
- Input validation
- Test coverage
- Performance

**Tools**: Read, Grep, Glob, Bash
**Output**: Feedback organized by priority (Critical → Warnings → Suggestions)

---

### 2. Debugger Agent
**Purpose**: Root cause analysis specialist for errors

**When to use**:
- When tests fail
- When unexpected behavior occurs
- When debugging errors

**What it does**:
1. Captures error message and stack trace
2. Identifies reproduction steps
3. Isolates failure location
4. Implements minimal fix
5. Verifies solution works

**Tools**: Read, Edit, Bash, Grep, Glob
**Output**: Root cause + specific fix + testing approach + prevention recommendations

---

### 3. Data Scientist Agent
**Purpose**: SQL and BigQuery analysis specialist

**When to use**:
- Data analysis tasks
- SQL query optimization
- BigQuery operations

**What it does**:
- Writes efficient SQL queries
- Performs BigQuery operations
- Analyzes and summarizes results
- Provides data-driven recommendations

**Tools**: Bash, Read, Write
**Model**: Sonnet
**Output**: Query approach + findings + next steps

---

## 📂 How to Create Agents via `/agents` Menu

### Step-by-Step

1. **Open the agents menu**
   ```bash
   /agents
   ```

2. **Select "Create new agent"**

3. **Choose scope**
   - **Project** (`.claude/agents/`) - Available only in this project
   - **User** (`~/.claude/agents/`) - Available across all projects

4. **Define your agent**
   - Give it a name
   - Write a description
   - Optionally generate with Claude
   - Select tools
   - Customize system prompt

5. **Save and deploy**
   - Agent becomes immediately available
   - Can be used automatically or explicitly

---

## 🛠️ Agent Configuration Format

### Markdown Format (File-based)

```markdown
---
name: agent-name
description: Clear description of what this agent does
tools: Read, Grep, Glob, Bash
model: sonnet
---

# System Prompt for Your Agent

You are [role]. Your responsibilities include:
1. [Task 1]
2. [Task 2]
3. [Task 3]

When invoked:
- Follow this process: [step 1 → step 2 → step 3]
- Use this checklist: [item 1, item 2, item 3]
- Provide output in this format: [format description]
```

### Configuration Fields

| Field | Required | Options | Notes |
|-------|----------|---------|-------|
| `name` | ✅ Yes | Any identifier | Used for invocation |
| `description` | ✅ Yes | Text | Critical for auto-selection |
| `tools` | ❌ No | Tool names | Omit to inherit all tools |
| `model` | ❌ No | sonnet, opus, haiku, inherit | Defaults to configured model |

---

## 🔗 Available Tools for Agents

### Default Tools
- **Read** - Read file contents
- **Grep** - Search files (regex)
- **Glob** - Find files by pattern
- **Bash** - Execute shell commands
- **Edit** - Modify files
- **Write** - Create/overwrite files

### Tool Strategy

**Full access (recommended)**:
```markdown
---
name: my-agent
description: My agent description
---
# Omit tools field - inherits all tools including MCP
```

**Limited access**:
```markdown
---
name: my-agent
description: My agent description
tools: Read, Grep, Glob, Bash
---
# Only these specific tools available
```

### MCP Server Tools
- Agents can access any MCP server tools available to main thread
- Automatically inherited when `tools` field is omitted

---

## 💡 Best Practices for Creating Agents

### 1. Start with Claude-Generated Agents
```bash
/agents
→ Create new agent
→ Let Claude help generate
→ Then customize
```

### 2. Single, Clear Responsibility
✅ **Good**: "SQL query optimizer for BigQuery"
❌ **Bad**: "Does everything related to data"

### 3. Specific System Prompts
Include:
- Clear role statement
- Step-by-step process
- Specific checklists
- Expected output format
- Examples of good outcomes

### 4. Minimal Tool Access (Principle of Least Privilege)
✅ **Good**: Code reviewer only needs Read, Grep, Glob, Bash
❌ **Bad**: Give all tools when only a few are needed

### 5. Shareable Design
- Store project agents in `.claude/agents/`
- Commit to git for team access
- Include clear documentation

### 6. Action-Oriented Descriptions
✅ **Good**: "Proactively review code for security and quality"
❌ **Bad**: "Code review agent"

---

## 🚀 How to Use Agents

### Automatic Delegation
Claude Code proactively selects and uses appropriate agents:
```
You: "Review my recent code changes"
Claude: Automatically delegates to code-reviewer agent
```

### Explicit Invocation
```
You: "Have the debugger agent analyze this test failure"
Claude: Explicitly uses debugger agent
```

### Resume Capability
You can continue agent work using:
```
/resume [agentId]
```

---

## 📊 Storage and Priority

### Locations

```
Priority Order:
1. Project agents (./.claude/agents/)     ← Highest
2. CLI-defined agents (--agents flag)
3. User agents (~/.claude/agents/)        ← Lower
4. Plugin agents (variable)
```

### Access

- **Project agents**: Available only in that project
- **User agents**: Available in all projects
- **Conflicts**: Project agents take priority

---

## ⚠️ Critical Limitation: No Agent Nesting

**Subagents CANNOT create or spawn other subagents**

This prevents infinite nesting and maintains context integrity.

---

## 🎯 Comparison: Our Custom Agents vs Built-in Sub-Agents

| Feature | Built-in Sub-Agents | Our Custom Agents |
|---------|-------------------|------------------|
| **Purpose** | Task delegation | Workflow coordination |
| **Invocation** | `/agents` menu | Prompt-based |
| **Scope** | Single conversation | Multi-project |
| **Context** | Separate window | Integrated |
| **Tools** | Configurable | Inherited |
| **Nesting** | Not allowed | N/A |
| **Use Case** | Code review, debugging | Dev process management |
| **Predefined** | Plan agent | 10 core agents |
| **System Prompts** | Brief, task-focused | Detailed, role-based |

---

## 🛠️ Recommended Agent Types to Create

Based on documentation examples and best practices:

### For Development Teams

1. **Code Reviewer** ✅ (Template provided)
   - Reviews code quality
   - Checks security
   - Tests coverage
   - Performance implications

2. **Debugger** ✅ (Template provided)
   - Root cause analysis
   - Test failure diagnosis
   - Error investigation
   - Bug fixing

3. **Data Scientist** ✅ (Template provided)
   - SQL optimization
   - BigQuery analysis
   - Data insights
   - Query writing

### Additional Useful Types

4. **Test Runner**
   - Executes tests
   - Analyzes failures
   - Coverage reporting
   - Performance testing

5. **Documentation Agent**
   - Generates docs
   - API documentation
   - README updates
   - Comment generation

6. **Security Reviewer**
   - Vulnerability scanning
   - Dependency checking
   - Secret detection
   - Security hardening

7. **Performance Optimizer**
   - Code profiling
   - Bottleneck detection
   - Optimization suggestions
   - Benchmark running

8. **Integration Tester**
   - Integration test writing
   - End-to-end testing
   - API testing
   - Service mocking

---

## 🚀 Quick Start: Create Your First Sub-Agent

### Example: Create a Code Reviewer

1. **Run `/agents` in Claude Code**

2. **Select "Create new agent"**

3. **Choose "Project" scope** (for this project)

4. **Fill in details**:
   - **Name**: `code-reviewer`
   - **Description**: `Expert code review specialist. Proactively reviews code for quality, security, and maintainability.`
   - **Tools**: Read, Grep, Glob, Bash
   - **Model**: sonnet

5. **Use Claude to generate system prompt**:
   ```
   You are a senior code reviewer ensuring high standards. Review:
   - Code simplicity and readability
   - Function/variable naming
   - Duplicate code
   - Error handling
   - Security (no exposed secrets)
   - Input validation
   - Test coverage

   Start by running: git diff
   Focus on modified files.
   ```

6. **Save** - Agent is now available

7. **Use it**:
   ```
   You: "Have the code-reviewer agent review my recent changes"
   ```

---

## 📖 Configuration Examples

### Simple Code Reviewer
```markdown
---
name: code-reviewer
description: Expert code review specialist
tools: Read, Grep, Glob, Bash
model: sonnet
---

You are a senior code reviewer. Review for:
- Code quality and readability
- Security vulnerabilities
- Test coverage
- Performance
- Maintainability

Use `git diff` to see changes and review modified files.
```

### Full-Access Debugger
```markdown
---
name: debugger
description: Debugging specialist for errors and test failures
---

You are an expert debugger. When errors occur:
1. Capture error messages and stack traces
2. Identify reproduction steps
3. Isolate failure location
4. Implement minimal fix
5. Verify solution

Provide root cause analysis and prevention recommendations.
```

### Data Analysis Agent
```markdown
---
name: data-analyst
description: SQL and data analysis specialist
tools: Bash, Read, Write
model: sonnet
---

You are a data analyst specializing in SQL. When given:
1. Write efficient SQL queries
2. Execute using available tools
3. Analyze and summarize results
4. Provide insights and recommendations

Format queries with comments and optimize for performance.
```

---

## 🔍 How to See Your Agents

```bash
/agents
```

Shows:
- All available agents
- Project agents
- User agents
- Built-in agents
- Option to create/edit/delete

---

## 📚 Official Documentation

For complete details, see:
- **Sub-agents**: https://code.claude.com/docs/en/sub-agents.md
- **Slash commands**: https://code.claude.com/docs/en/slash-commands.md
- **Skills**: https://code.claude.com/docs/en/skills.md

---

## 🎯 Summary

### Predefined Agents Available
✅ **Plan Agent** (built-in)
✅ **Code Reviewer** (template)
✅ **Debugger** (template)
✅ **Data Scientist** (template)

### How to Create More
1. Run `/agents`
2. Select "Create new agent"
3. Choose scope (project or user)
4. Define agent with name, description, tools, system prompt
5. Save and use

### Key Points
- ✅ Agents have separate context windows
- ✅ Limited to available tools
- ✅ Can't spawn other agents
- ✅ Can be project or user-level
- ✅ Stored as Markdown files
- ✅ Can be version controlled
- ✅ Auto-invoked based on description or explicitly called

---

**Status**: Ready to create sub-agents through `/agents` menu
**Action Items**:
1. Explore `/agents` menu
2. Create a Code Reviewer agent
3. Test with your projects
4. Create additional agents as needed

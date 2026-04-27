According to the sources, the most significant rework required to achieve multiplicative efficiency gains—moving from 10–20% improvements to daily production cycles—involves **dismantling the traditional engineering process and rebuilding it around the assumption that AI is the primary builder** 1, 2\.  
The specific rework that has proven worth the investment includes:

### 1\. Unifying the Codebase into a Monorepo

The most critical architectural rework was moving from multiple independent repositories to a **unified monorepo** 3\. This change was necessary because:

* **Visibility:** Fragmented systems are "opaque" to AI agents; a monorepo makes the codebase "legible," allowing the AI to see the full picture and reason about cross-service implications 3\.  
* **Simplicity:** It allows agents to run integration tests locally and handle changes that touch multiple parts of the system simultaneously 3\.

### 2\. Re-architecting Infrastructure for "Legibility"

The sources emphasize that if AI cannot read the logs, it cannot diagnose problems 3\. This required:

* **Structured Signals:** Ensuring all infrastructure (AWS, CloudWatch) exposes **structured, queryable signals** rather than just raw data 3\.  
* **The Triage Engine:** Building a "Self-Healing Feedback Loop" that clusters production errors, scores severity, and auto-generates investigation tickets with full context for engineers to validate 4, 5\.

### 3\. Dismantling the PM and QA Bottlenecks

Traditional human-speed processes often become constraints when build times drop from months to hours 2\.

* **PM Rework:** Moving away from weeks-long research and specification documents toward **rapid prototype-ship-test-iterate loops** 2\.  
* **QA Rework:** Replacing manual QA teams with **AI-built testing platforms** that can validate code at the same speed it is generated 2\.

### 4\. Implementing a Deterministic CI/CD Pipeline

To take advantage of AI, the deployment process must be **strictly deterministic** so agents can predict outcomes and reason about failures 4\. This includes:

* A **six-phase pipeline** (Verify → Build/Deploy Dev → Test Dev → Deploy Prod → Test Prod → Release) with no optional phases and no manual overrides 4\.  
* **AI Code Review Gates:** Implementing parallel AI review passes (quality, security, dependency scans) as mandatory gates rather than suggestions 4\.

### 5\. Redesigning Organizational Roles

The company had to shift the definition of an engineer from someone who writes code to someone who **enables agents to do useful work** (Harness Engineering) 1\.

* **The Architect:** This role focuses on designing the **Standard Operating Procedures (SOPs)** that teach AI how to work and criticizing AI proposals rather than just following them 5\.  
* **The Operator:** This role focuses on **investigating AI-assigned tasks**, validating fixes, and reviewing for strategic risk 6\.

### 6\. Synchronizing Non-Engineering Functions

The sources argue that engineering speed is irrelevant if other departments remain human-speed bottlenecks 7\. Reworking **marketing and operations** to be AI-native—such as using AI to generate release notes, motion graphics, and social posts—was essential to ensure the entire company moves at "agent speed" 8\.  

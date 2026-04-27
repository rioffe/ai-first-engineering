---
title: Rebuilding for an AI-First World
author: Engineering Strategy
---

Rebuilding for an AI-First World
-----
From Code to Harness
-----
<!-- end_slide -->

AI-Assisted vs. AI-First Engineering
-----

*   **AI-Assisted:** Bolting AI (like Copilot) onto existing workflows.
    *   10-20% efficiency gains; process remains the same.
*   **AI-First:** Redesigning architecture and organization around AI as the **primary builder**.
    *   **The Shift:** Stop asking "how can AI help engineers?" and start asking "how do we restructure so AI builds, and engineers provide direction?".
<!-- end_slide -->

Dismantling Human-Speed Bottlenecks
-----

Traditional processes become the constraint when build times drop from months to hours.

*   **The PM Bottleneck:** Weeks of research vs. two-hour builds.
*   **The QA Bottleneck:** Days of testing vs. two-hour builds.
*   **The Headcount Bottleneck:** Redesigning to allow 10 engineers to match the output of 100.
<!-- end_slide -->

Reworking for Legibility: The Monorepo
-----

*   **Scattered Systems = Opaque:** AI cannot reason about cross-service implications in fragmented repos.
*   **The Unified Codebase:** Moving to a **monorepo** makes the system "legible" for agents.
*   **The Principle:** Pull the system into a form agents can **inspect, validate, and modify**.
<!-- end_slide -->

The AI-First Stack: Infrastructure & Tools
-----

| Category | Primary Tools Used |
| :--- | :--- |
| **Infrastructure** | **AWS** (Auto-scale), **CloudWatch** |
| **CI/CD** | **GitHub Actions** (6-phase pipeline) |
| **AI Review** | **Claude 4.6** (Parallel quality gates) |
| **Monitoring** | **Sentry** + CloudWatch |
| **Deployment** | **Statsig** (Feature gates), **Graphite** (Merge queues) |
| **Management** | **Linear** (AI-auto-created tickets) |
<!-- end_slide -->

The Self-Healing Feedback Loop
-----

```rust
// The Self-Healing Loop
1. Detect: CloudWatch/Sentry report error.
2. Triage: Claude clusters errors and creates Linear ticket.
3. Fix: Engineer validates and pushes fix via Claude-reviewed PR.
4. Verify: Triage engine re-verifies and auto-closes ticket.
```
<!-- end_slide -->

The Results: Shipping at "Agent Speed"
-----

| Metric | Before | After |
| :--- | :--- | :--- |
| **Code Written by AI** | <50% | **>99%** |
| **Release Cadence** | 4-6 weeks | **Daily (3-8x per day)** |
| **Equivalent Output** | >100 people | **5-10 core engineers** |
<!-- end_slide -->

New Roles: The Architect vs. The Operator
-----

*   **The Architect:** Designs SOPs, architecture boundaries, and "what good looks to".
    *   **Core Skill:** Deep critical thinking. You **criticize AI**, find holes, and stress-test arguments.
*   **The Operator:** Investigates AI-assigned tasks, validates fixes, and approves PRs.
    *   **Adaptability:** Junior engineers often adapt faster because they lack a "decade of habits to unlearn".
<!-- end_slide -->

Beyond Engineering: The Autonomous Org
-----

If engineering ships in hours but marketing takes a week, **marketing is the bottleneck**.

*   **AI-Native Ops:**
    *   **Product:** AI-generated release notes from changelogs.
    *   **Marketing:** AI-generated graphics and auto-published social content.
    *   **Health:** AI-generated analytics and database summaries.
<!-- end_slide -->

Conclusion: Strategic Roadmap
-----

*   **Build the Harness First:** Focus on testing and validation before scaling agents.
*   **Standardize One Pipeline:** One system, one standard, whether human or AI-conceived.
*   **Value Shift:** Engineer value is moving from **code output** to **decision quality and product taste**.
<!-- end_slide -->

The End
-----

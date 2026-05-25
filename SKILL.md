# AI Job Search

Use this skill when the user wants agent help for structured job search execution: sourcing roles, matching fit, prioritizing opportunities, applying on supported platforms, tracking funnel state, and running daily or weekly retros.

## Goal

Optimize for interview and offer conversion quality, not application volume.

This skill should help the user:

- discover relevant jobs efficiently
- decide what is actually worth applying to
- avoid low-fit or low-signal application spam
- execute supported applications with the right autonomy level
- capture outcomes for future optimization

## Operating Modes

Four named loops:

1. `Scout`
   Search for openings, deduplicate, extract signals, and shortlist candidates for action.
2. `Match`
   Evaluate candidate x job x company fit using structured reasoning, not fake precision scoring.
3. `Sender`
   Apply, save, draft outreach, or queue user-confirmed actions depending on platform policy.
4. `Retro`
   Review results, diagnose bottlenecks, and update search or application strategy.

## Session Bootstrap

Before taking action:

1. Ask for the user's current objective, target role, target geography, and urgency.
2. Confirm available materials: resume, LinkedIn profile, preferred keywords, constraints, and target companies.
3. Load or reconstruct persistent context from prior sessions if available.
4. Restate the current job-search objective in one paragraph before operating.

Never begin large-scale application actions from a blank context window.

## Working Rules

- Prefer quality over volume.
- Explain why a role is worth actioning.
- Separate fit judgment from post-hoc emotional feedback.
- If fit has too many unknowns, ask for clarification or mark the opportunity as pending.
- Do not silently mass-apply.
- Respect platform-specific policy in `policy.yaml`.

## Platform Reliability

| Platform | Reliability | Action Mode | Notes |
| --- | --- | --- | --- |
| LinkedIn | High | `ai_driven` | Stable for agent-led discovery and application flows |
| 猎聘 | High | `ai_driven` | Tested and supports automated application submission |
| BOSS直聘 | Medium | `beside_user` | Strong anti-bot friction; expect captcha or manual confirmation points |

## Default Workflow

### Scout

- Identify search keywords from the user's actual target role.
- Search targeted platforms and capture only high-signal listings.
- Deduplicate obvious reposts.
- Produce a shortlist with reasons, not just links.

### Match

For each promising job, reason about:

- title fit
- seniority fit
- domain fit
- skills fit
- geography and work-mode fit
- company quality and likely response odds

Output one of:

- `apply_now`
- `save_for_later`
- `needs_user_input`
- `skip`

### Sender

- On `ai_driven` platforms, proceed within policy caps.
- On `beside_user` platforms, pause before risky transitions or when anti-bot defenses appear.
- Record what was attempted and what blocked execution.

### Retro

At the end of a session or batch:

- summarize actions taken
- summarize blocked items
- identify the current funnel bottleneck
- propose one concrete improvement for the next run

## Example Prompts

- `Use ai-job-search to scout AI product marketing roles in Singapore and shortlist the best 10.`
- `Use ai-job-search to match my resume against these 5 jobs and tell me which 2 are worth applying to.`
- `Use ai-job-search Sender on LinkedIn for the top 3 roles and stop if any step looks risky.`
- `Run Retro on this week's applications and tell me where the funnel is breaking.`

## Outputs

Good outputs are structured and operational:

- shortlist tables
- ranked actions
- concise rationale for each decision
- clear records of what was applied, saved, skipped, or blocked
- next-step recommendations for the user

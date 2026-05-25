# ai-job-search-skill

Hermes skill for AI Job Search OS: Scout / Match / Sender / Retro across BOSS直聘, LinkedIn, 猎聘, and similar job platforms.

This repository contains the installable Hermes skill layer for the broader AI Job Search OS project:

- Main system repo: https://github.com/Xiao-yun-Hu/ai-job-search-os
- This repo: Hermes-ready skill packaging, platform policy, and installer

## What This Skill Does

This skill turns job search into an agent workflow focused on conversion quality rather than application volume.

Core loops:

- `Scout`: collect and shortlist roles worth attention
- `Match`: evaluate candidate-job-company fit
- `Sender`: execute applications or assisted applications under platform policy
- `Retro`: review funnel outcomes and adjust next actions

## Platform Status

| Platform | Status | Notes |
| --- | --- | --- |
| LinkedIn | Stable | Supports agent-driven apply and follow-up workflows |
| 猎聘 | Stable | Tested end-to-end and supports automated application flow |
| BOSS直聘 | Restricted | Best run in guarded or beside-user mode due to captcha and anti-bot friction |

## Install

```bash
git clone git@github.com:Xiao-yun-Hu/ai-job-search-skill.git
cd ai-job-search-skill
bash install.sh
```

Then start Chrome with CDP enabled:

```bash
open -a "Google Chrome" --args --remote-debugging-port=9222
```

## Use in Hermes

After install, ask Hermes to:

```text
Load the ai-job-search skill and onboard me.
```

Or give a direct task:

```text
Use ai-job-search to scout AI solutions roles in Shanghai, rank the top opportunities, and prepare the next 5 actions.
```

## Repository Contents

- `SKILL.md`: runtime instructions for the agent
- `policy.yaml`: platform execution policy and safety caps
- `install.sh`: local installer for Hermes skill registration

## Philosophy

This is not an application spam bot.

The intended operating model is:

1. Filter hard
2. Prioritize fit
3. Apply deliberately
4. Track outcomes
5. Improve weekly

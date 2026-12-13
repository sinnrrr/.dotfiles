---
name: scheduled-digests
description: Use when setting up a recurring report job. Terse, Telegram.
version: 1.0.0
author: Dmytro + Hermes
license: MIT
metadata:
  hermes:
    tags: [cron, digest, telegram, gmail, notion, automation]
    related_skills: [hermes-agent, email-voice]
---

# Scheduled digests for Dmytro

## When to Use

Creating or tuning any recurring job that reports to the user: unanswered emails, tracker syncs, deadline watchers, update checks. Hermes cron mechanics and pitfalls (home channel, delivery checks, model pins) live in the hermes-agent skill, background-systems reference. Load it too.

## Procedure

1. Start with one read-only job. Add write jobs (for example a Notion sync) only after the read-only one is trusted, and make their first version propose changes instead of writing.
2. Write a self-contained prompt. State READ ONLY explicitly and list the forbidden actions (send, reply, draft, label, archive, delete).
3. Create with `cronjob_manage action=create`, `deliver: telegram`, natural schedule (`every monday 9am`). Times are MST.
4. Recommend a model and give the user the pin command. Sonnet fits judgment-light weekly checks. Haiku misjudges what needs attention, and Opus is overkill.
5. Fire one `run` immediately. Check the real output file and the gateway log for delivery before reporting success.
6. Show the user the actual output and ask whether it is useful. Expect a tuning round.

## Output rules (his preferences)

- He already knows his own context. Never describe what an item is about and never paste full subjects. Use a 2 to 4 word topic label (`Workday final round`, `UBC reference`).
- Format for Telegram markdown, which the adapter renders: a bold header, then one bullet per item, for example:
  `**Waiting on replies**` then `- **<first name or org>** · <topic> · <N>d`
- Set `wrap_response: off` on the job so the "Cronjob Response" header and footer do not clutter the message.
- No intro, no advice, no closing line.
- Nothing to report means `[SILENT]`, so no message is sent.
- Most urgent first.

## Flag only what is actually overdue

An item is reported only when he is actually blocked on it and a reasonable wait for its type has passed. Optional low-stakes asks (passing along a friend's profile, casual "let me know" notes) never qualify, because a reminder about them is noise. Default waits for unanswered sent email, in business days since his latest send (tell the job to count business days, or it counts calendar days and flags items early):

- recruiters, hiring managers, scheduling asks, vendors: 3
- favours such as references and intros: 5
- universities, government offices, institutions, lawyers, landlords: 10

Drop anything older than 3 times its wait, since a follow-up is no longer useful by then. Use a lookback window longer than the longest wait (30 days) so slow categories stay visible. Count a request sent twice once, from the latest send. Skip thank-yous, confirmations, FYIs, auto mail, invites and mass templates.

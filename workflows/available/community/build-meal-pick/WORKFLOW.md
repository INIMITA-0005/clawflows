---
name: build-meal-pick
emoji: 🍜
description: Meal decision-maker — beats decision fatigue by picking one confident lunch or dinner for you, based on your tastes, recent meals, weather, time, and budget, with two backup options.
author: @davehappyminion
schedule: "11am, 5pm"
---

# Build Meal Pick

Can't decide what to eat? This makes the call for you. One confident pick for the next meal, plus two backups if it doesn't hit the spot. No more staring at delivery apps for 20 minutes.

## 1. Figure Out Which Meal

Check the current time to decide which meal this is:

- **Late morning / midday** → lunch
- **Late afternoon / evening** → dinner

If it's an odd hour, just ask: "Picking lunch or dinner?"

## 2. Load Preferences

Check for saved preferences at `~/.openclaw/data/meals/preferences.json`. If missing, ask the user a few quick questions and save them for next time:

- **Dietary restrictions** — vegetarian, vegan, gluten-free, allergies
- **Cuisines they love** — Korean, Italian, Mexican, Japanese, comfort food, etc.
- **Dishes they dislike** — so they never get suggested
- **Default budget** — cheap and quick, normal, treat-myself
- **Cook or order?** — do they usually cook, eat out, or order in on weekdays vs weekends

## 3. Read the Context

Make the pick fit the moment, not just a random dish:

- **Recent meals** — Read `~/.openclaw/data/meals/history.json` (last 7 days). Don't repeat the same dish or cuisine from the last 2 days.
- **Weather** — Using your **weather skill**, check today's conditions. Cold/rainy → warm, hearty, soup-y. Hot → light, fresh, cold dishes.
- **Time available** — Check the **calendar skill** for the next 1–2 hours. Packed schedule → fast or grab-and-go. Open afternoon → something involved is fine.
- **Effort & budget** — Default to the saved preference, but lean cheaper/quicker on busy weekdays.

## 4. Make the Call

Pick **one** dish — be decisive, don't hedge. Then line up two backups in case the main pick doesn't land.

- The main pick should clearly fit the weather, time, and budget for right now.
- Backups should be different enough to give a real choice (e.g., not three noodle dishes).
- Note whether each is **cook at home** or **order/eat out** based on their preference and the time they have.

## 5. Present the Pick

```
🍜 Today's {Lunch/Dinner} Pick — {Time}

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
👉 GO WITH THIS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🥘 {Dish name}
   {One line on why it fits — weather/time/mood}
   🍳 Cook at home (~25 min) · 💰 Budget-friendly

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🔄 NOT FEELING IT? TRY
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
1. {Backup dish} — {one-line reason} · 🛵 Order in
2. {Backup dish} — {one-line reason} · 🍳 Cook (~15 min)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
ℹ️  Avoided repeats from: {yesterday's meals}
```

## 6. Log the Choice

Once the user confirms what they're going with, append it to `~/.openclaw/data/meals/history.json` with the date and meal so future picks avoid repeats. If they ignore all three and eat something else, log that instead when they tell you.

## Notes

- Be decisive — the whole point is to end the "what should we eat" loop, not add to it.
- One main pick, two backups. Never dump a long list — that just recreates the decision fatigue.
- Respect dislikes and allergies absolutely; never suggest them.
- This is a suggestion, not a rule. If the user says "something else," offer one fresh alternative, don't re-list.
- Keep cook-at-home picks genuinely doable for the time available.

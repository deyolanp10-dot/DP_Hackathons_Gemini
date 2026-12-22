# Demo script

For a live demo or as the video narration. Timed for 3 minutes; if the event's limit differs,
scale the middle and keep the opening short.

## Setup

- Start state: {{ACCOUNT_DATA_AND_SCREEN_BEFORE_STARTING}}
- Start command: `{{RUN_COMMAND}}`
- Input to paste: `{{DEMO_INPUT}}`
- Reset between runs: `{{RESET_COMMAND}}`
- All demo data is synthetic. Notifications off, unrelated tabs closed, no keys on screen.

## Run

| Time | On screen | Say |
|---|---|---|
| 0:00–0:20 | {{USER_SITUATION}} | {{PROBLEM: one person, one concrete pain}} |
| 0:20–0:30 | {{PRODUCT_FIRST_SCREEN}} | {{WHAT_IT_IS: one sentence}} |
| 0:30–1:45 | {{MAIN_TASK_START_TO_FINISH}} | {{WHAT_THE_USER_GETS_AT_EACH_STEP}} |
| 1:45–2:15 | {{HARDER_CASE_OR_ERROR_HANDLED}} | {{WHY_THIS_CASE_IS_HARD}} |
| 2:15–2:40 | {{ARCHITECTURE_OR_CODE}} | {{WHAT_THE_SPONSOR_TECH_DOES_HERE}} |
| 2:40–3:00 | {{RESULT_AND_PROJECT_URL}} | {{MEASURED_RESULT_AND_WHAT_IS_NEXT}} |

## If something breaks

- API slow or down: {{RECORDED_RUN_OR_CACHED_RESULT}}. Say that it's recorded.
- App crashes: run the reset command, then continue from {{RECOVERY_POINT}}.

## Likely questions

- Why does this need {{MODEL_OR_SPONSOR_API}}? {{ANSWER}}
- What was built during the event? {{ANSWER}}
- What does a run cost, and how long does it take? {{MEASURED_ANSWER}}
- Where does it fail? {{ANSWER}}

# Success metrics: Read-along highlighting

*Fictional numbers, to show the method.*

## The metric that decides

**Book completion rate for children aged 4–8 on audio picture books:** books finished ÷ books started.

- **Today:** 30%.
- **Target:** 33%, a 10% relative lift.

**Why this metric:** it measures the brief's problem directly (children stop following the book). Time spent in the app would go up even if highlighting only distracted them.

## Supporting metrics

| Metric | Expected direction |
|---|---|
| Share of children who keep highlighting on after 2 weeks | High. If parents turn it off, the feature isn't helping |
| Words tapped per book | Some, not zero, not hundreds |
| Books started per child per week | Flat or up |

## Guardrails: must not get worse

| Guardrail | Limit |
|---|---|
| Crash-free sessions in the reader | No drop beyond 0.1 percentage points |
| Page-turn time, p95 | ≤ 300 ms (requirement RA-9) |
| Audio start time, p95 | No increase over 100 ms |
| Sync-error events | < 1% of books opened |
| Subscription cancellations in the test group | No significant increase |

## Experiment design

- **Design:** an A/B test, 50/50, randomised per child, for children aged 4–8 who open an audio picture book.
- **Sample size:** to detect 30% → 33% with α = 0.05 and 80% power we need **3,763 children per group** (`python tools/sample_size.py 0.30 0.33`).
  - About 4,000 eligible children start such a book each week, so each group fills in about two weeks.
  - **Run for 3 full weeks** anyway, so weekday and weekend reading are both covered and the novelty effect fades.
- **Decide in advance:**
  - **Ship** if completion is up significantly and no guardrail is broken.
  - **Iterate** if completion is flat but the toggle stays on.
  - **Roll back** if a guardrail breaks.
- **Don't peek and stop early.** Look at the results once the sample size is reached.

## Segments to check (not to decide on)

- **Age 4–5 vs 6–8:** the brief's risk for the youngest readers.
- **Arabic vs English books:** right-to-left rendering.
- **Low-end vs high-end devices:** the performance guardrail.

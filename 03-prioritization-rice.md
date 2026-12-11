# Prioritisation with RICE

*Fictional numbers, to show the method.* Data: [`rice.csv`](rice.csv). Ranking: `python tools/rice.py`.

**RICE = Reach × Impact × Confidence ÷ Effort**

- **Reach:** users affected per quarter.
- **Impact:** 3 = massive, 2 = high, 1 = medium, 0.5 = low, 0.25 = minimal.
- **Confidence:** how sure we are of the other numbers. 100%, 80% or 50%.
- **Effort:** person-months across design, engineering and QA.

| Rank | Idea | Reach | Impact | Confidence | Effort (pm) | RICE |
|---|---|---|---|---|---|---|
| 1 | Dark mode | 30,000 | 0.25 | 100% | 0.5 | 15,000 |
| 2 | Read-along audio highlighting | 18,000 | 2 | 80% | 3 | 9,600 |
| 3 | Arabic and English UI switch per child | 8,000 | 2 | 80% | 2 | 6,400 |
| 4 | Parent weekly email summary | 25,000 | 0.5 | 50% | 1 | 6,250 |
| 5 | Reading streak badges | 15,000 | 1 | 50% | 2 | 3,750 |
| 6 | Offline downloads for trips | 9,000 | 1 | 80% | 2 | 3,600 |
| 7 | Teacher classroom accounts | 2,000 | 3 | 50% | 6 | 500 |

## The decision

**Next big bet: Read-along highlighting. Dark mode ships alongside as a small task.**

RICE is an input, not the decision:

- **Dark mode tops the list only because it is cheap.** Its impact on reading is minimal. It fits in a sprint next to a bigger bet, so it ships, but it isn't the bet.
- **Read-along serves this quarter's goal**: more children finishing books. Of the ideas with real impact, it scores highest. Its confidence is 80%, not 100%, because of the open questions in the brief. The experiment in [success metrics](04-success-metrics.md) is how those get answered.
- **Not now:**
  - **Streak badges** could reward fast page-flipping over reading, a risk RICE doesn't capture.
  - **Teacher accounts** open a new segment, which needs a strategy decision first, not a score.

## Where RICE can mislead

- **Impact and confidence are guesses.** Writing the reason next to each number (see `notes` in the CSV) makes the guess open to challenge.
- **Small efforts inflate scores.** Always look at impact alone too.
- **RICE ignores dependencies, strategy and risk.** These are written down next to the ranking, not hidden in it.

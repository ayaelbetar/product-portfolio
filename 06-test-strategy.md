# Test strategy: Read-along highlighting

*Fictional product, to show the method.*

## Approach: test by risk

The effort goes where a failure would hurt most, or is most likely.

| Risk | Likelihood | Impact | Where it's tested |
|---|---|---|---|
| The highlight drifts from the audio | High | High: the core of the feature | Unit (timing maths), integration (player + timings), device |
| Right-to-left lines highlighted in the wrong order | Medium | High: half the catalog | Component tests with Arabic fixtures, device |
| Slower page turns on low-end phones | Medium | High: a guardrail | Performance budget in CI, low-end device |
| A book without timings crashes the reader | Low | High | Unit + E2E |
| The screen reader is interrupted | Medium | Medium | Manual with VoiceOver and TalkBack, automated focus check |
| An old app version breaks on the new book format | Low | High | Contract test on the download format |
| The toggle isn't remembered per child | Medium | Low | Unit + E2E |

## Test levels

| Level | What | Tool |
|---|---|---|
| **Unit** | Timing maths: position → word; seek; drift detection; line wraps; RTL ordering | Jest |
| **Component** | The text renders highlights for English and Arabic fixtures; underline + contrast | React Native Testing Library |
| **Contract** | The book download with and without a timings file; old clients ignore the file | Schema tests on the API |
| **E2E** | The acceptance criteria in [`05-acceptance-criteria.feature`](05-acceptance-criteria.feature) on real builds | Maestro on iOS and Android |
| **Performance** | Page-turn p95 and audio start time against a budget | Device run on a low-end Android phone, CI budget check |
| **Accessibility** | Contrast; focus doesn't move; nothing is announced; reduce motion | Automated checks + manual VoiceOver and TalkBack |
| **Exploratory** | A 60-minute session per platform: a real child's way of using it, rapid tapping, headphones, interruptions | Charter-based, notes in the ticket |
| **Experiment QA** | Each variant shows the right experience; events carry the variant | Analytics debugger + test accounts |

## Devices

| Device | Why |
|---|---|
| Low-end Android, 2 GB RAM | The performance guardrail |
| Mid-range Android | Most of our users |
| iPhone, current and 3 years old | iOS rendering |
| iPad, landscape | Larger text layout |

Each device is tested in **English and Arabic**, and with a **large font size**.

## Entry and exit criteria

**Entry, before QA starts:**
- Word timings exist for at least 20 test books.
- The feature flag works.
- Unit tests are green.

**Exit, before the A/B test starts:**
- Every `Must` requirement has a passing acceptance scenario.
- No open critical or major bugs.
- The performance budget passes on the low-end device.
- An exploratory session is done on each platform.
- Analytics events are checked in both variants.

## Traceability

| Requirement | Acceptance scenario | Automated test | Manual |
|---|---|---|---|
| RA-1 sync ≤ 150 ms | @RA-1 | unit: position→word; E2E sync check | device spot check |
| RA-2 right to left | @RA-2 | component: Arabic fixture | device |
| RA-3 controls | @RA-3 (4 examples) | unit: seek; E2E | |
| RA-4 tap to hear | @RA-4 | E2E | exploratory |
| RA-5 toggle per child | @RA-5 | unit: preference store; E2E | |
| RA-6 no timings | @RA-6 | unit + E2E | |
| RA-7 contrast + underline | @RA-7 | component contrast check | |
| RA-8 screen reader | @RA-8 | automated focus check | VoiceOver, TalkBack |
| RA-9 page turn p95 | @RA-9 | CI performance budget | low-end device run |
| RA-10 offline | @RA-10 | E2E in airplane mode | |
| RA-11 reduce motion | not yet (Could) | | |
| Edge: drift | @edge | unit: drift detection | |

Every `Must` requirement has at least one automated test. The `Could` requirement (RA-11) has none yet, and the matrix says so instead of hiding it.

## Out of scope for testing

- Audio quality and the recordings themselves. That is the content team's review.
- The accuracy of the forced alignment, beyond the drift check. The content team spot-checks it.

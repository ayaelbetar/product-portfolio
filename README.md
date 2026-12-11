# product-portfolio

One feature taken from idea to test plan, the way I work between product and QA.

The product is **fictional**: *Story Shelf*, a reading app for children aged 3–12, used by parents. The users, numbers and research are made up to show the method. Nothing comes from a real company.

## The path

| Step | Document | Question it answers |
|---|---|---|
| 1 | [Product brief](01-product-brief.md) | Who has what problem, and how do we know? |
| 2 | [Prioritisation with RICE](03-prioritization-rice.md) | Of seven ideas, which do we build next, and why? |
| 3 | [PRD: Read-along highlighting](02-prd-read-along.md) | What exactly are we building, and what are we not? |
| 4 | [Success metrics](04-success-metrics.md) | How will we know it worked, and that nothing broke? |
| 5 | [Acceptance criteria](05-acceptance-criteria.feature) | When is each requirement done? Written in Gherkin. |
| 6 | [Test strategy](06-test-strategy.md) | How do we test it, by risk, and how does each requirement trace to a test? |

The numbers come from small scripts, not mental maths:
- [`tools/rice.py`](tools/rice.py) ranks [`rice.csv`](rice.csv).
- [`tools/sample_size.py`](tools/sample_size.py) sizes the experiment.

```bash
python tools/rice.py
python tools/sample_size.py 0.30 0.33
```

## Why PM and QA in one place

**A requirement nobody can test isn't finished, and a test that traces to no requirement is noise.** That's why the PRD gives every requirement an ID, every acceptance criterion and test cites one, and the test strategy ends with a traceability matrix.

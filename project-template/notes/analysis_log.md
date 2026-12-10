# Analysis log

One entry per round of analysis, newest first. It records what each round asked, what was run and what was found, so the work can be picked up months later, by a person or an AI tool, without anyone explaining it. How to write working documents is in the lab handbook's working-documents page.

- **State the question before running anything.** When extra specifications cost almost nothing, a written question is what keeps a round from turning into a search for results.
- **List every specification you ran**, including the ones that did not work, not only the one you report.
- **Say whether each result is current.** A result is current only if it came from the current code and data; updated inputs do not mean the models were rerun. Give the commit that produced it.
- Never edit an old entry's results. If you rerun, add a new entry.

---

## YYYY-MM-DD · [topic]

**Takeaway.** [The main finding in one or two plain sentences, before anything else.]

**Question.** [What this round set out to answer, written before running it.]

**Specification.**

- Sample: [who and which rows, and any row dropped, with the reason]
- Outcome: [formula]
- Key variables: [a formula for each, showing the numerator, the denominator and the order of transformations]
- Missing versus zero: [for each derived variable, when it is missing and when it is zero]
- Model: [equation, standard errors]
- Specifications run: [each one, with which is the main one]

**Decisions and reasons.** [One reason per choice that is not obvious, written so a referee would accept it. Confirmed decisions also go in `DECISIONS.md`.]

**Status and evidence.** [current or superseded; commit; links to scripts and output files]

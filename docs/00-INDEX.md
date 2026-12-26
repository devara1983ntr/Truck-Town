# Documentation Index

Ten documents. Each owns one subject; nothing is explained twice.

| # | Document | Answers |
|---|---|---|
| 00 | **Index** (this file) | Where everything is |
| 01 | [Executive Summary](01-EXECUTIVE-SUMMARY.md) | What is this, what state is it in, what do I do next |
| 02 | [Repository Audit](02-REPOSITORY-AUDIT.md) | What was actually in the source repository; duplication analysis |
| 03 | [Defect Register](03-DEFECT-REGISTER.md) | Every confirmed defect, with reproduction and evidence |
| 04 | [Artifact Catalog](04-ARTIFACT-CATALOG.md) | Every archive and file group, with hashes and verdicts |
| 05 | [Build and Run](05-BUILD-AND-RUN.md) | How to open, run, and verify both builds |
| 06 | [Verification Evidence](06-VERIFICATION-EVIDENCE.md) | The commands run and their real output |
| 07 | [Provenance](07-PROVENANCE.md) | Where each artifact came from; the three lineages |
| 08 | [Roadmap](08-ROADMAP.md) | What remains before 1.0.0, ordered |
| 09 | [Deletion Manifest](09-DELETION-MANIFEST.md) | What was removed and the justification for each |

---

## Documentation conventions used here

These rules are enforced throughout, and differ from the inherited documentation
partly because the inherited sets broke them.

**Evidence tiers.** Every factual claim carries one of these, explicitly:

| Tier | Meaning |
|---|---|
| **Verified** | Reproduced during this audit; command and output are in [06](06-VERIFICATION-EVIDENCE.md). |
| **Inherited** | A claim from an earlier document that was re-checked and found consistent. |
| **Unverified** | A claim nobody has tested (e.g. anything requiring a physical Android device). |
| **Refuted** | A claim that testing contradicted. |

**No placeholders.** There are no invented statistics, no "lorem ipsum" performance
figures, no fictional test results. Where a number does not exist, the document says
so. Where something is not measured, it is labelled *Not measured* — it is never
estimated and presented as fact.

**One owner per topic.** Feature status lives in one place; other documents link to
it rather than restating it, so they cannot drift apart.

**Specification is not implementation.** Anything in the roadmap that has not been
built is described as *proposed*, never as a feature.

---

## Inherited documentation

Three earlier documentation generations are preserved verbatim in
[`../archive/`](../archive/) rather than merged, because they describe different
builds and contradict each other on scope. See
[07-Provenance](07-PROVENANCE.md) for which generation describes which build.

Reading them as current would be a mistake; they are kept as history.

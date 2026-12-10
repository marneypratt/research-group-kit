# Data and security

| Data | Where it can live | Notes |
| --- | --- | --- |
| Code, de-identified data, outputs | Private repos in the group's GitHub organization (on the university's enterprise GitHub if it offers one) | Only data at risk levels your university approves for that GitHub (often Low and Moderate only); keep repos under 1 GB and files under 100 MB |
| Low- or moderate-risk data that is not public (de-identified surveys, licensed or administrative data) | Your project folder in the group's storage on the university research cluster | Members of the group's cluster allocation; a restricted folder when the data agreement requires one. See [where-code-runs.md](where-code-runs.md) |
| Identifiable data (field experiments, survey PII) | University storage approved for high-risk data, per the IRB protocol | Only people listed on the protocol |
| Manuscripts | Word in the project's Shared Drive folder, or Overleaf synced to the project's paper repo | A paper repo is private and in the organization, like the project repo |
| Project log and thinking memos | The project repo: weekly update issues, `DECISIONS.md`, `notes/` | Readable by everyone with access to the repo |
| Drafts for comment, slides, partner files | Lab Shared Drive, one folder per project | Owned by the lab, so files stay when people leave; identifiable data only if the university approves Drive for that risk level |

Why code lives in GitHub and documents on the shared drive, and not in Dropbox or in one place, is in [why-github-and-a-shared-drive.md](why-github-and-a-shared-drive.md).

Before setting up storage for a new study, check your university's data risk classification guide, its storage recommendations and the IRB protocol, write a data management plan if the project needs one (many universities provide DMPTool templates), and note the location in the repo's `data/raw/README.md`.

Never put identifiable data in GitHub or in a personal laptop folder that syncs to a consumer cloud. Keep it out of AI tools too, unless the tool is approved for that data (below).

## Projects led outside the group

Projects from before your PhD or postdoc, or led by faculty at other universities, follow the lead institution's rules.

- **Their data stays where that project's IRB protocol and data agreements say**, which is often the other university's systems. Do not copy it into the group's cluster storage or onto your laptop unless the agreement allows it.
- **The lead faculty member decides** where the code lives and who can see it. These repos do not have to be in our organization.
- **Your university's IRB** may need to be involved when you work on another institution's human-subjects project, so check with them.
- **Tell [advisor] the project exists**, so that you can plan your time together and no data ends up somewhere it should not be. [advisor] does not need access.

## AI tools and data

Identifiable data, partner-confidential data and confidential referee reports stay out of AI tools, including AI coding tools that can read files on your computer, unless the tool is approved for that data and the partner agreement allows it.

**Approved AI tools:** [List your university's approved AI tools and the data risk levels each covers, and link its current list. For example, at Stanford: Claude for Education, signed in with a Stanford account through single sign-on, is approved for low-, moderate- and high-risk data other than PHI (see the [current list](https://uit.stanford.edu/ai/services)); personal accounts are not approved for university data.]

An approved tool still needs the IRB protocol and the partner agreement to allow that use. Whether a manuscript you are reviewing can go into any AI tool is set by the journal's reviewer policy, so check it first.

## If something goes wrong

If identifiable data or a credential is committed to GitHub, uploaded to the wrong place, or shared with an AI tool by mistake, tell your advisor the same day. Some incidents need to be reported to the IRB or university IT, and acting quickly makes them much easier to fix.

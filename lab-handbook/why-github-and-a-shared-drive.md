# Why GitHub and a shared drive

People reasonably ask why the group uses two places, and why not Dropbox, or a shared drive alone with an `AGENTS.md` or `CLAUDE.md` file and a wiki, or GitHub alone. This page gives the reasons. In short, a project produces two kinds of files that need different tools, and everything has to belong to the group and sit somewhere the university has approved for it.

"Shared drive" here means a drive owned by the group, not by a person: a Google Shared Drive, or a Microsoft Teams or SharePoint site if that is what your university provides. [Replace with the one your group uses.]

## The short answer

| Option | What it does well | Why it is not enough on its own |
| --- | --- | --- |
| GitHub alone | A history of every change to code and outputs, review before a change lands, a snapshot at each submission, and it is what AI coding tools are built to work with | Word files, slides and PDFs do not work in Git; no comments or suggestions in documents; files over 100 MB are rejected; coauthors and RAs who do not code would need Git to read a draft |
| A shared drive alone, with an `AGENTS.md` and a wiki | Co-editing and comments, easy for everyone, owned by the group, and often approved for more sensitive material than GitHub | No history across the whole project, no review before a change lands, no snapshot at submission; AI agents edit the live shared files directly; code in a synced folder breaks |
| Dropbox, iCloud or a personal OneDrive | Easy syncing | Unless the university provides it, it runs on personal accounts: each file belongs to whoever uploaded it and sits in consumer cloud storage. It has the same problems as a shared drive for code |
| GitHub and a shared drive | Each kind of file in the tool built for it, both owned by the group, and usually free through the university | Two places to look, and some time to learn Git |

## Two kinds of files

**Files a computer runs:** cleaning and analysis code, and the tables, figures and small data files the code produces. These are plain text, and the questions we need to answer about them are exact ones. Which version of the code produced Table 3? What changed between the submitted draft and the revision? Who changed this line, and why? Git answers these line by line, for the whole project at once.

**Files people read and discuss:** drafts in Word, slides, memos, survey instruments, signed agreements and referee reports. Git stores these as opaque files, so it cannot show what changed inside a Word document or combine two people's edits to it. What matters for these files is co-editing, comments and suggestions, and access for people who never write code, which is what a shared drive is good at.

Putting both kinds in one tool means one of them is handled badly.

## Why GitHub for code and outputs

- **A history you can trust.** Every change is recorded with who made it, when and why, across all files together. When a referee asks about a number a year later, we can go back to the exact version that produced it. A project kept in a synced folder tends to be versioned by copying instead (`scripts 2`, `scripts 3`, `paper_v5_final_final.docx`), and soon nobody can say which copy produced which table.
- **Review before a change lands.** A pull request shows a change line by line, so a coauthor or the advisor can read it before it becomes the version everyone uses.
- **A snapshot at each submission.** A tag marks the exact code and outputs behind each submitted draft ([github-basics.md](github-basics.md)), and the replication package is built from it. GitHub also connects to Zenodo, which can give a release a DOI.
- **Made for AI coding tools.** Claude Code, Copilot, Cursor and similar tools work on Git repos. Whatever an agent changes shows up as a diff that you read before you commit, and one step undoes all of it.
- **Data stays out by default.** The template's `.gitignore` keeps raw data, common data formats and credentials out, so code can be shared with the team, and with AI tools, without the data coming along.
- **Owned by the group.** Repos belong to the group's organization, so they stay when a student leaves.

## Why a shared drive for documents

- **It is where feedback happens.** Comments, suggestions and tracked changes in Google Docs and Word sit next to the text they are about.
- **Everyone can use it.** Coauthors, RAs and staff can open a folder in a browser without learning Git.
- **Any file type, and room for large files.**
- **Often approved for more sensitive material.** Check which data risk levels your university approves for its drive and for its GitHub. The drive is often approved for higher levels (at Stanford, for example, Google Drive is approved for high-risk data other than protected health information, while the enterprise GitHub is approved for low and moderate risk only). Even so, keep identifiable data in the storage named in the IRB protocol, and put partner-confidential material and referee reports in the project's folder on the drive, limited to the project team.
- **Owned by the group.** Files on a group-owned drive stay when the person who made them leaves. A shared folder in someone's personal drive does not work this way: each file belongs to whoever created it.

## Why not Dropbox, iCloud or a personal OneDrive

- **They usually run on personal accounts.** Unless the university provides the service, each file belongs to whoever uploaded it and leaves with them, and it sits in consumer cloud storage, where [data-and-security.md](data-and-security.md) says sensitive data never goes.
- **They usually cost money,** while the university's drive and enterprise GitHub are often free.
- **They add nothing for documents** that a shared drive does not already do.
- **Synced folders and Git do not mix.** A Git repo kept inside Dropbox, iCloud or a desktop-synced drive can be corrupted by the syncing, and two people saving the same file produce "conflicted copy" duplicates.

## Why not a shared drive with an AGENTS.md and a wiki

An instruction file for AI agents is a good idea, and it belongs in the repo, where the agent's work can be reviewed and undone. The project template includes one: `AGENTS.md`, which most coding agents read, and a `CLAUDE.md` that points to it.

- **No review, and no undo across files.** An agent working in a drive folder edits the live files everyone is using. The drive keeps a separate version history for each file, so there is no record that the agent changed twelve files at once and no single step to put them back. In a repo, the same change is one diff to read and one commit to revert.
- **No snapshot.** There is no way to mark the state of every file at the moment of submission.
- **Syncing breaks code.** Scripts and agents that write many files quickly into a synced folder produce conflicts and duplicate files, and a Git repo kept inside one can be corrupted.
- **Data drifts in.** A working folder on a drive ends up holding the data next to the code, and an agent pointed at the folder reads all of it. That breaks the rule that identifiable and partner-confidential data stays out of AI tools ([workflow-and-ai-norms.md](workflow-and-ai-norms.md)).
- **The wiki.** This handbook is a repo, so changes are proposed as pull requests, reviewed each quarter and kept with their history. A wiki has no review step and tends to go stale. You do not need Git to suggest a change here: open the page on github.com, click the pencil icon, and GitHub opens the pull request for you.

## Why not GitHub alone

- **Documents do not work in Git.** There is no record of what changed inside a Word file or a slide deck, no way to combine two people's edits, and the repo grows with every save.
- **No comments or suggestions** on documents, which is where most feedback happens.
- **People who do not code** would need Git to read a draft.
- **Size limits.** Files over 100 MB are rejected, and repos should stay under 1 GB.
- **Risk level.** University enterprise GitHub is often approved for low- and moderate-risk data only.

## When one place is enough

A piece of work with no code and no data, such as a literature review, an essay or a policy piece, can live on the shared drive alone. Create the repo as soon as it gets code or data.

## The costs, and how we keep them small

- **Two places to look.** The repo's README links to the project's drive folder and the paper, and [data-and-security.md](data-and-security.md) says what goes where.
- **Learning Git.** GitHub Desktop covers almost everything day to day, and [github-basics.md](github-basics.md) covers the rest.
- **Never the same file in both places.** If a file lives on the drive, the repo links to it.

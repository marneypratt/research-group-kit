# Undergraduate and masters research assistants

For RAs, and for the PhD students who supervise them. Everything in [workflow-and-ai-norms.md](workflow-and-ai-norms.md) and [data-and-security.md](data-and-security.md) applies to RAs too. This page covers what is different.

## How it works

- Every RA has one supervisor: the PhD student who leads the project (or a postdoc). The supervisor assigns the work, meets with the RA weekly and reviews what they produce.
- [advisor] approves each RA before they start and meets them at the start and end of the arrangement. An RA can go to [advisor] directly at any time, especially about a problem with the project or the supervision.
- RAs work with us for course credit, through a summer or funded program, or as volunteers. The expectations on this page are the same for all three.

## Before an RA starts

The supervisor writes a short scope (half a page) and sends it to [advisor] for approval:

- The project and the RA's tasks for the first month
- Hours per week, start date and end date
- The arrangement: credit (how many units), a program (which one, and its deadlines and required reports), or volunteer
- What the RA will learn from the work

**Course credit:** agree the units and the deliverable before the enrollment deadline. Hours follow the university's guideline for research units [for example, about three hours of work per week for each unit].

**Programs:** the supervisor records the program's deadlines (progress reports, posters, final reports) as issues in the project repo and helps the RA meet them.

**Volunteers:** set an end date at the start, and renew it by agreement. A volunteer can stop at any time. Check with [advisor] before taking on a volunteer who is not a current student at the university.

## First week (RA checklist)

- [ ] Read [workflow.md](workflow.md), [data-and-security.md](data-and-security.md) and this page
- [ ] Read the scope and agree your weekly meeting time with your supervisor
- [ ] Do steps 1 and 2 of the GitHub setup in [onboarding.md](onboarding.md), then send your supervisor your GitHub username. You will be given Write access to your project's repo only.
- [ ] Read [github-basics.md](github-basics.md) if you are new to Git
- [ ] Join the group's reference library if you will do literature work
- [ ] Get access to the project's folder on the group's shared drive
- [ ] Read the project repo's README and the most recent paper draft or proposal, so you know what the work is for

## First week (supervisor checklist)

- [ ] Ask [advisor] or another owner to give the RA Write access to the project repo, and add them to the project's shared drive folder and the group's reference library
- [ ] Add the RA to the group's RA roster (a sheet on the group's shared drive): project, arrangement, start and end dates, and what access they were given
- [ ] Hold a first meeting: walk through the scope, the repo and the question the paper is asking, and set the weekly meeting time
- [ ] Assign a small first task that can be finished and reviewed within the week, so that problems show up early
- [ ] Schedule the RA's first meeting with [advisor]
- [ ] Add the RA's name, arrangement and end date to the team line of the project README

## Weekly rhythm

1. **Tasks are written down.** The supervisor records each task as an issue in the project repo: what to do, what "done" looks like, and when it is due.
2. **Send a written update the evening before your weekly meeting:** what you finished, hours worked, where you are stuck, and what you plan to do next. A few lines is enough.
3. **Push your work before the meeting**, even if it is unfinished.
4. **Ask early.** If you have been stuck for 30 minutes, message your supervisor. A question costs them two minutes. A wrong guess can cost you a week.
5. **Say so in advance** if exams or deadlines mean you will do less in a given week. That is fine. Going silent is not.

## Standards for the work

**Data collection and cleaning**

- Record the source and the date for everything you collect.
- Never edit raw files. Make every change in a script, so that it can be rerun and checked.
- Keep a running note of judgment calls (an ambiguous case and what you decided). Raise the hard ones with your supervisor before you decide.
- When a task is hand-coding, do it by hand. Do not use an AI tool to code or classify unless your supervisor asked for that, because it changes what the data means.

**Coding and analysis**

- Follow the conventions in the project repo's `code/README.md`.
- Work on a branch and open a pull request. Your supervisor reviews it before it is merged.
- Commit at the end of every working session.

**Literature review**

- Add every paper to the group's reference library.
- Read the paper before you summarize it. Do not rely on the abstract or an AI summary.
- For each paper, note the question, data, method, main finding and how it relates to our project.

**AI tools:** the AI norms in [workflow-and-ai-norms.md](workflow-and-ai-norms.md) apply in full. Tell your supervisor in your weekly update how you used AI, and never pass on a citation, number or quote you have not checked against the source.

## Data, computing and access

- **Most RA work needs no access to the real data.** Literature work, hand-coding public sources, cleaning public data, and writing code against the project's fake data in `data/sample/` all happen on a laptop and in the project repo. The supervisor runs the code on the real data on the research cluster. Start new RAs this way.
- **When an RA needs non-public data,** [advisor] approves it first, and the RA completes human subjects training and is added to the IRB protocol before any access. The supervisor then asks [advisor] to add the RA to the group's cluster allocation.
- **Cluster access is broad.** On most clusters, every member of the group can read all of the group's shared storage, not only their own project's folder. Before an RA is added, check that no dataset in the shared storage is limited by its data agreement to named people; any that is must be in a restricted folder first ([where-code-runs.md](where-code-runs.md)).
- **Identifiable or partner-confidential data:** RAs do not get access without an explicit exception from [advisor].
- **GitHub and the Drive stay narrow.** RAs are invited to the organization but not added to the [group] team, so they see only their project's repo, and they get only their project's shared drive folder.
- **AI tools:** only the university's approved AI accounts, never a personal account, for anything beyond public data ([data-and-security.md](data-and-security.md)).
- Keep project files in the repo and on the group's shared drive, not only on your laptop.
- If something ends up in the wrong place, tell your supervisor and [advisor] the same day ([data-and-security.md](data-and-security.md)).

## Credit and authorship

- RAs who make a real contribution are thanked by name in the paper's acknowledgments.
- Coauthorship depends on intellectual contribution (design, analysis, interpretation or writing), not on hours worked. If you want to work toward coauthorship, say so early. [advisor] decides with the project lead, and the decision goes in the project's `DECISIONS.md`.
- You may describe the work on your CV and in applications. Ask your supervisor before you share unpublished results, data or drafts outside the group.
- [advisor] writes recommendation letters for RAs who have worked with the group for at least a quarter, with input from the supervisor. Ask at least three weeks before the deadline and send your CV and a short summary of what you did.

## When an RA leaves

In the last week, the RA:

- [ ] Pushes all code and moves any working files into the repo or onto the group's shared drive
- [ ] Writes a handover note in the project repo's `notes/` folder (the project template has `ra_handover_TEMPLATE.md`): what is done, where everything is, what is unfinished, and anything the next person should know
- [ ] Walks the supervisor through the work
- [ ] Deletes local copies of project data

The supervisor:

- [ ] Confirms they can find and run everything
- [ ] Asks [advisor] or another owner to remove GitHub, shared drive, reference library, cluster and other storage access within a week of the end date, and records the removal date in the RA roster
- [ ] Has a short closing conversation with the RA, with feedback in both directions
- [ ] Tells [advisor] how it went, in a few lines, for future letters and acknowledgments

## For PhD student supervisors

- **You are responsible for RA work that enters the paper.** Check it before it enters the analysis.
- **Scope small.** Give tasks that take about a week, with a written definition of done and an example of good output.
- **Review the first output within two days.** Mistakes caught on the first 20 rows are cheap. Mistakes caught after 2,000 are not.
- **Spot-check data work.** Recheck a random sample yourself (about 10 percent) and record the error rate in that week's update issue. For hand-coding, have a second person code a sample and compare.
- **Explain why.** Tell the RA how the task fits into the paper. People make better judgment calls when they know what the data is for.
- **Meet weekly and keep the meeting.** If you must cancel, reply to the written update instead.
- **Give specific feedback**, and say what was done well. For many RAs this is their first research experience.
- **Do not hand over data the RA is not cleared for,** and do not share your own credentials or logins.
- **Raise problems with [advisor] early:** an RA who has gone quiet for a week, work that is not at the standard needed, or a scope that has turned out to be wrong.

# Onboarding checklist

Undergraduate and masters RAs: use the first-week checklist in [research-assistants.md](research-assistants.md) instead of the one below.

## Week 1

- [ ] Read [workflow.md](workflow.md) and [workflow-and-ai-norms.md](workflow-and-ai-norms.md)
- [ ] Complete human subjects training if you will touch field or survey data, and get added to the relevant IRB protocols
- [ ] Join the group's shared reference library (for example a Zotero group): install the Zotero desktop app and browser connector, sign in, accept the invitation and sync
- [ ] Get added to the lab Shared Drive
- [ ] Sign in to the university's approved AI tool with your university account (see [data-and-security.md](data-and-security.md))
- [ ] Optional: find another student to swap drafts with for peer review
- [ ] Set up GitHub (below), and read [github-basics.md](github-basics.md) if you are new to Git
- [ ] If your project uses data that is not public, get an account on [the university research cluster] and set up your project folder, and read [where-code-runs.md](where-code-runs.md)
- [ ] Create an Overleaf account with your university email and link it to GitHub (Overleaf Account Settings); each project's paper repo is set up as described in the Overleaf section of [github-basics.md](github-basics.md#overleaf)

## GitHub setup

We use [our university's enterprise GitHub / a GitHub organization], with repos in the **[ORGANIZATION]** organization shared with the **[group]** team. Many universities offer a free enterprise GitHub linked to university logins; check with your IT office, since it usually comes with data approvals and keeps repos with the group after students graduate.

1. **Link a GitHub account to your university email.** If you have an account, go to Settings > Emails, add your university address and verify it. If not, create one at github.com/join with your university email. Use a recognizable username.
2. **Join the organization** following [your university IT's join instructions, or the invitation the advisor sends].
3. **Tell [advisor] when you have joined, and send your GitHub username**, so you can be added to the [group] team.
4. **Start new projects from the template.** Open the project-template repo, click **Use this template** > **Create a new repository**, set **Owner** to the organization, choose **Private**, and name it following the convention in [github-basics.md](github-basics.md). Then go to Settings > Collaborators and teams > **Add teams** and add the [group] team.
5. **Existing repos in your personal account:** transfer them to the organization (repo Settings > General > Danger Zone > Transfer). History, issues and collaborators move with them.

**Always check a new repo is Private.** If the organization is shared across the university, a repo set to Internal is visible to everyone there, and Public is visible to everyone.

## For owners (the advisor and a co-administering student)

- **Add and remove people** through the team's Members page, or through a university group linked to the team if your enterprise GitHub supports that (membership then syncs automatically). Remove people when they graduate or leave.
- **Team settings:** make the team Secret if the organization is shared, so only its members and organization owners can see it.
- **Repo roles:** Write for students and RAs, Admin for owners only.
- **Coauthors at other universities:** add them as outside collaborators on the specific repos they work on. Remove access when a project ends.
- **Zotero group library:** create it from the advisor's Zotero account (zotero.org > Groups > Create a New Group, or File > New Library > New Group in the desktop app), as a Private group, with library reading, editing and file editing limited to members. Make the co-administering student an admin. Use one collection per project, named like the repo. Every member sees the whole library, since Zotero has no per-collection permissions. Group PDFs count against the owner's file storage only, so either buy a storage plan on the owner's account or turn file storage off and keep key PDFs in the project's Shared Drive folder; check whether your university has an institutional Zotero plan first.
- **Personal versus group repos:** research projects, the template and this handbook belong in the organization. Personal websites and anything you would take with you to another job stay in your personal account.

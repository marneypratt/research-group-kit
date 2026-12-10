# Where code runs and where data lives

The rule: data stays in one place that is approved for it, code moves to the data through GitHub, and only aggregate results come back. Nobody keeps working copies of non-public data on a laptop or passes data files around.

[Replace the bracketed names with your university's systems. Examples from Stanford are given in parentheses.]

## By kind of data

| Data | Where it lives | Where the code runs |
| --- | --- | --- |
| Public data, or small low-risk files | A laptop, the repo (if small and the license allows), or the project's shared drive folder | A laptop |
| Low- or moderate-risk data that is not public (de-identified surveys, licensed or administrative data) | Your project folder in the group's storage on [the university research cluster] (Stanford: Sherlock) | [the university research cluster] |
| High-risk data (identifiable data, PII) | [the university's secure platform for high-risk data] (Stanford: Carina), as named in the IRB protocol | That platform |

Not sure which row your data is in? Check the IRB protocol and the data agreement, and ask [advisor] before you download anything. Datasets too large for the group's allocation go on [larger long-term storage] (Stanford: Oak).

## The group's cluster space

- **Getting an account.** [advisor] sponsors accounts in the group's allocation on [the university research cluster]; send them your university ID. Many clusters offer a browser interface with RStudio, Jupyter and VS Code (Stanford: Sherlock OnDemand), which spares you the command line.
- **Your project folder.** Each project has its own folder in the group's shared storage, named like the repo. Record the path in the project repo's `data/raw/README.md`.
- **Who can see it.** Group storage on most clusters is readable by every member of the group. If a data agreement limits who may see a dataset, ask the cluster's support team for a folder restricted to the people it names, or, if your group prefers, set up a restricted folder for every project.
- **Keep project data in the project folder.** Not only in your personal home folder, which [advisor] cannot open and which may be archived or deleted when your account closes; and not in scratch space, which is usually purged after a set time.
- **Make raw files read-only** once they are in place, so nobody overwrites them by accident.
- **Backups.** Check whether each storage tier is backed up. Large, cheap storage often is not, so keep a second copy of the raw data in approved storage.

## Day to day

1. Write your code where you are comfortable. Working directly on the cluster through its browser interface is often simplest, since you write and test against the real data in one place. If you write code on your laptop instead, use the real data when it is public or low risk; for data that cannot be on a laptop, you can test against a small fake dataset in the repo's `data/sample/` folder (optional; see its README). Commit and push.
2. On the cluster, pull in your copy of the repo (keep it in your home folder) and run `run_all.sh`. Your `paths_local` file on the cluster points at your project folder (see the template's `code/README.md`).
3. Commit the aggregate outputs from the cluster, push, and pull them on your laptop if you work there. Cleaned data made from non-public files stays on the cluster and out of git.

[advisor] reruns a project the same way, against the same project folder. With seeds set and software versions pinned, they should get the same numbers.

- **Software.** Load software with the cluster's module system at the top of `run_all.sh`, and record the versions in the README. Use `renv` for R packages or a `requirements.txt` for Python.
- **GitHub from the cluster.** Cloning a private repo needs an SSH key or a personal access token. If your organization uses single sign-on, GitHub may ask you to authorize the key or token for the organization.

## Laptops and syncing

- **No copies of non-public data on laptops** by default.
- **Desktop sync for a shared drive** (Google Drive for desktop, OneDrive) is fine for documents and for public or low-risk files. For moderate-risk data, use it only with [advisor]'s agreement, on a laptop that meets the university's security standards for that risk level, and only if the IRB protocol and data agreement allow it. Never for high-risk data. Even where it is allowed, every synced laptop is another copy to secure, and removing someone from the drive does not remove copies already on their machine.
- **Never keep a Git repo inside a synced folder** (desktop sync, Dropbox, iCloud). Syncing can corrupt it.
- **AI coding tools** on the cluster run only through university-approved AI accounts ([data-and-security.md](data-and-security.md)), and follow the repo's `AGENTS.md`, which tells agents not to open the data.

## Shared teaching machines

Many universities also run shared computers for coursework (Stanford: FarmShare). They are easy to get onto, but storage is usually personal and tied to the student's account, with no group space, so data there leaves with the student and the advisor cannot open it. They may also be restricted to certain kinds of research. Use them for coursework and for trying things out with public data, not as the home of a project's data.

## Research assistants

How RAs get access to data, the cluster, GitHub and the shared drive is in [research-assistants.md](research-assistants.md). In short: most RA work needs no access to the real data, and since cluster storage is readable by every group member, move any dataset limited to named people into a restricted folder before adding an RA.

## When you leave

- All project data is in the project folder, nothing only in your home folder.
- The repo's `data/raw/README.md` gives the folder's path.
- [advisor] asks the cluster's support team to close your account. Check what happens to files in group spaces when an account closes; on most clusters they stay.

## For owners

- **Membership.** Add and remove people through the cluster's support team, and review the member list when they send it.
- **New project.** The student creates the project folder and records its path. When a data agreement limits who may see a dataset, ask for a restricted folder and have someone outside the project check that they cannot open it.

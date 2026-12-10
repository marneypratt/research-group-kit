# Raw data (not stored in this repo)

Raw data stays outside GitHub. This file records where it is and how to get access.

- **Location:** [for non-public low- or moderate-risk data, the project's folder on the university research cluster, giving the full path; for high-risk data, the secure platform's project; for public data, the source]
- **Where the code runs:** [laptop / research cluster / secure platform]
- **Risk classification:** [Low / Moderate / High]
- **Who has access:** [names; for identifiable data, only people listed on the IRB protocol]
- **How to request access:** [steps]
- **Files and what they contain:** [list]

Each person sets the path to this location once per machine in a `paths_local` file at the repo root (see `code/README.md`). If you write code on a laptop for data that cannot be on one, you can test against fake data in `data/sample/` (optional).

Rules:

- Non-public data stays in the location above: no working copies on laptops, and no syncing it through desktop sync, Dropbox or iCloud, except as the handbook's where-code-runs page allows.

- Data with personal identifiers never goes into GitHub or a personal laptop folder that syncs to a consumer cloud, and stays out of AI tools unless the tool is approved for that data.
- The repo's `.gitignore` keeps everything in this folder except this README out of Git. Store raw files in the location above, not here.
- Check which data risk levels your university approves for GitHub; at many universities it is approved for low and moderate risk data only.
- Keep the repo under 1 GB and individual files under 100 MB. Large de-identified files go in approved storage or Git LFS.

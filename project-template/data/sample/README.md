# Optional: fake data for laptop work

`sample.csv` here is the fake data for the template's worked example: 200 made-up rows with an id, cohort, treatment, gender, team size (missing for some rows) and an outcome. Replace it with fake data shaped like your own project's data, or delete it.

Use this folder only if you want to write code on a laptop for data that cannot be on one. If you work directly on the research cluster, or the data is public or low risk (use the real data instead), you do not need it, and you can delete this folder.

A fake dataset has the same columns, variable names and types as the real data, so code can be written and debugged on a laptop without any real data present. It can also stand in for restricted data in a replication package. The real runs happen where the data lives (see `data/raw/README.md`).

- Make it up: generate it with a script in `code/`, or type a few dozen rows by hand. Never take a subset of the real data, even a small one.
- Keep it small, a few hundred rows at most, and save it as `.csv` so it can be committed.
- It is worth the effort only if it matches the real data's structure closely enough to catch bugs. For complicated data (panels, linked files, networks), working on the cluster is usually easier.
- Keep it current when the real data's columns change.

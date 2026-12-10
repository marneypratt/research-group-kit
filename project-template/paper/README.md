# Paper

The manuscript is not kept in this folder. Pick Word or LaTeX at the start of the project and record the choice in `DECISIONS.md` (the lab handbook's workflow page covers the choice).

- **Word:** one live file in the project's Shared Drive folder, under `[project]/paper/`. Scripts write tables as `.docx` or `.rtf` and figures as `.png` or `.pdf`; insert them unchanged, and check numbers in the text against `output/tables/in_text_numbers.csv`. Citations come from the group Zotero library through the Zotero plugin for Word.
- **LaTeX:** an Overleaf project synced to its own repo, `[group]-[project]-paper`, because Overleaf can only sync a whole repo. After running `bash run_all.sh`, copy `output/tables/` and `output/figures/` into the paper repo unchanged, push, and pull the changes into Overleaf. The bibliography is `references.bib` in the paper repo, exported from the project's Zotero collection. Setup steps are in the handbook's GitHub basics page.

**Manuscript:** [link to the Word file, or to the Overleaf project and the -paper repo]

Either way, do not edit tables or figures by hand or type numbers into the paper. Before sending a full draft to your advisor, complete the "Draft ready for review" checklist in this repo (Issues > New issue).

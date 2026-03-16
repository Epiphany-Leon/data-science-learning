# Data Science Learning Journey

This repository is a public-facing version of my data science learning process.

## Repository Goals

- Show a clear learning path from foundations to project work.
- Preserve hands-on artifacts instead of only keeping final conclusions.
- Keep the public repository lightweight and easier to understand.

## Learning Path

1. Foundations
   - SQL database build practice
   - SQL query practice
2. Project-based analysis
   - Taobao user behavior analysis
   - Content community user segmentation
3. Reflection and next steps
   - See [docs/learning-roadmap.md](/Users/admin/Documents/GitHub/data-science-learning/docs/learning-roadmap.md)

## Repository Structure

```text
data-science-learning/
├── foundations/
│   └── sql-practice/
├── projects/
│   ├── content-community-user-segmentation/
│   └── taobao-user-behavior-analysis/
├── docs/
│   └── learning-roadmap.md
├── README.md
└── pyproject.toml
```

## Public Scope

Included:

- Personal SQL practice files
- Case study notebooks that represent my own learning output
- Project-level README files and roadmap documentation

Excluded from version control:

- Third-party course material bundles
- Excel template collections
- Large raw CSV files
- Reference attachments or materials that may not be suitable for redistribution

## Projects

### SQL Practice

See [foundations/sql-practice/README.md](/Users/admin/Documents/GitHub/data-science-learning/foundations/sql-practice/README.md).

### Taobao User Behavior Analysis

See [projects/taobao-user-behavior-analysis/README.md](/Users/admin/Documents/GitHub/data-science-learning/projects/taobao-user-behavior-analysis/README.md).

### Content Community User Segmentation

See [projects/content-community-user-segmentation/README.md](/Users/admin/Documents/GitHub/data-science-learning/projects/content-community-user-segmentation/README.md).

## Local-Only Materials

The `_private/` directory is reserved for materials I want to keep locally but not publish, including:

- original course packs
- template resources
- large raw datasets
- supporting attachments that are not clearly open for redistribution

## Reproducibility

This repository uses `uv` for environment management.

```bash
uv sync
uv run jupyter lab
```

Some notebooks depend on local datasets that are intentionally not committed. Project README files describe what is missing and where to plug local data back in.

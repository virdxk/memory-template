# Security Policy

## Private Data

Do not commit real project data, customer names, credentials, tickets, internal
URLs, local machine paths, screenshots, transcripts, or generated workspace
state to this repository.

Use a separate private vault for real work. This repository is a template.

## Before Publishing

Run:

```bash
scripts/check-public-safety.sh
```

Also review:

```bash
git status --short
git ls-files
```

## Reporting Issues

Open a GitHub issue for template problems. Do not include secrets or private
project details in reports.

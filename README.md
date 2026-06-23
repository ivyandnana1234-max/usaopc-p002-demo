# P002 GitHub Pages Demo

This directory is the public deploy package for the P002 demo.

## Public Content Boundary

Only publish files in this directory.

Do not publish:

- `data/`
- `docs/`
- local validation CSV files
- first-wave outreach drafts
- non-anonymized prospect lists

## Files

```text
index.html
.nojekyll
README.md
publish_github_pages.sh
```

`index.html` is the anonymized public version of the Weekly ICP Signal Report demo.

## One-command Publish After GitHub CLI Auth

Run this from this directory after `gh auth login`:

```bash
./publish_github_pages.sh
```

Optional custom repository name:

```bash
./publish_github_pages.sh my-custom-repo-name
```

## Suggested GitHub Pages Setup

Repository name:

```text
usaopc-p002-demo
```

Visibility:

```text
public
```

Pages source:

```text
main branch / root
```

Expected URL:

```text
https://ivyandnana1234-max.github.io/usaopc-p002-demo/
```

## Published URL

```text
https://ivyandnana1234-max.github.io/usaopc-p002-demo/
```

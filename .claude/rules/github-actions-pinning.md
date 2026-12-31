---
paths: ".github/workflows/*.yml"
---

# GitHub Actions Pinning

Pin every `uses:` action to a full commit SHA, with its full version as a trailing comment:

```yaml
- uses: <owner>/<repo>@<full commit SHA> # vX.Y.Z
```

This holds for **all** actions — GitHub-authored and third-party alike — so the supply chain is uniform and auditable: a tag can be repointed, a commit SHA cannot. The `github-actions` Dependabot ecosystem bumps the SHAs and updates the version comment, so pinning does not freeze versions.

Write the full version, with nothing after it. Dependabot updates a comment only when it ends in the version of a tag on the old SHA. Once an action's `vX` tag moves off that SHA, a `# vX` comment stops matching, is skipped, and can end up naming the wrong version. Put any other note on the line above.

When adding or updating an action, resolve its full version tag, not the moving `vX`, to a SHA rather than using the bare tag:

```sh
gh api repos/<owner>/<repo>/commits/<vX.Y.Z> --jq '.sha'
```

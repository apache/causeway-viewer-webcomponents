# Viewer update evidence

At c081e90 the root aggregator includes foundation, htmx, htmx-security-secman, security-secman, vue, vue-security-secman, sample-html, sample-petclinic-domain, sample-htmx-petclinic and sample-vue-petclinic.
The viewer controls HTMX in htmx/pom.xml and Playwright in both browser samples.
The parent, framework version and inherited BOM declarations belong to Causeway.
The standalone workflow references checkout, setup-java and setup-node.
The eight npm projects and their lockfiles are inventoried by the directories in .github/dependabot.yml.

On 2026-12-22 GitHub reported main as default, no dynamic updater runs, no viewer Dependabot PRs, main unprotected and auto-merge disabled.
There was no .asf.yaml or version update configuration at the starting SHA.
The API account had push access without administration rights.
Alerts and automated security fixes both returned 404, security settings were absent from repository metadata and Actions workflow permissions returned 403.
Ask ASF administrators to confirm alerts and automated security PRs independently, enable required verification on main, confirm the approved automation identity and allow auto-merge.
Until confirmed, record these security controls as unknown and keep promotion subject to human action.

Both f1ebab1e02c and 758ef25c3ac installed all 165 core projects in separate initially empty caches with JDK 21.0.10 and Maven 3.9.13.
The updated verification script repeated installation and passed standalone validation and clean verification in both disposable checkouts.
The installed BOM and parent matched the source files.
Coverage tests exercised missing, duplicate, new and unpaired paths.
A PDF.js manifest edit in a disposable clone passed the frontend check with 196 assets.
Adding stale text to generated/licenses/THIRD-PARTY.json caused the expected diff failure on regeneration.

In disposable clones with changed package manifests, PDF.js, Vaadin Fields and Reference regenerated cleanly.
Grid initially lacked Playwright Chromium and the Vue sample had no Vitest cases.
After installing matching Chromium and allowing the empty sample suite, Grid, Vue and the sample production build passed.
The sample ran no Vitest tests.
Vaadin Actions and Menubar failed their existing npm audit gates on @vaadin/component-base ([GHSA-gwfx-7pfc-xg68](https://github.com/advisories/GHSA-gwfx-7pfc-xg68)).
Keep those gates in place and route remediation through dependency review.
Six promotion tests now cover retained branches and competing writers as well as stale results and hosted policy fallback.

## Hosted verification on 2026-12-22

[Viewer PR #1](https://github.com/apache/causeway-viewer-webcomponents/pull/1) merged at 238f032.
The [compatibility run](https://github.com/apache/causeway-viewer-webcomponents/actions/runs/51014381519) verified that viewer against Causeway 758ef25 and github-actions[bot] opened [baseline PR #17](https://github.com/apache/causeway-viewer-webcomponents/pull/17).
Only .github/framework-revision changed.
The promotion job left the PR pending for manual handling.
GitHub reported no rules on main and no branch protection.
The [PR check](https://github.com/apache/causeway-viewer-webcomponents/actions/runs/51022316293) on 692e00f reported action_required.
A maintainer must review the workflow, approve its run and check the result before merging.
This confirms the restricted-permissions path.
Successful verification of that PR and unattended merging remain unverified.

All six initial Dependabot runs succeeded.
The [Maven discovery log](https://github.com/apache/causeway-viewer-webcomponents/actions/runs/51014395179) shows updates for HTMX, Playwright and build-helper-maven-plugin.
The [repeat Maven job](https://github.com/apache/causeway-viewer-webcomponents/actions/runs/51014406061) recognised the existing PRs.
Neither inspected log reported an unresolved snapshot parent.
The [npm job](https://github.com/apache/causeway-viewer-webcomponents/actions/runs/51014407256) covered the eight configured directories.
The [Actions job](https://github.com/apache/causeway-viewer-webcomponents/actions/runs/51014406724) recognised the setup-node PR.

### Evidence for the Causeway routing check

[Dependabot PR #5](https://github.com/apache/causeway-viewer-webcomponents/pull/5) targeted viewer main and proposed actions/setup-node v6 to v7 in .github/workflows/verify.yml and .github/workflows/compatibility.yml.
Both [verification runs](https://github.com/apache/causeway-viewer-webcomponents/actions/runs/51014983097) [passed](https://github.com/apache/causeway-viewer-webcomponents/actions/runs/51014972778).
[PR #2](https://github.com/apache/causeway-viewer-webcomponents/pull/2) targeted htmx/pom.xml and failed verification.
Updater discovery and candidate compatibility are separate results.
The recorded security settings remain unknown.

The archive checks passed the standalone Maven build at the recorded core SHA f1ebab1, manifest coverage, both Ruby tests, six promotion tests and the negative snapshot checks.

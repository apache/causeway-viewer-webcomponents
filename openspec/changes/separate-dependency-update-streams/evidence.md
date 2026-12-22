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

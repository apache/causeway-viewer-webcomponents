# Independent review of simplify-viewer-core-integration

I reviewed the viewer changes from `cb7b312` through `5a147ff`, including proposal `eddf320`, implementation `3418aa2` and the tasks and manual tests.
The viewer index and working tree were clean before review.

## Regressions introduced by this change

No findings.
The four triggers in `.github/workflows/verify.yml:19-26` share a read-only job.
The single framework checkout at `.github/workflows/verify.yml:42-47` replaces both the recorded revision and the separate compatibility checkout.
The PR frontend check remains conditional on pull requests at `.github/workflows/verify.yml:56-61`.

## Pre-existing defects

No findings in the reviewed paths.

## Verification and open questions

No unmet requirements identified.
I compared the delta with the viewer dependency update spec and the archived separate-dependency-update-streams design.
I traced the revision logging, version guard and isolated Maven repository through `.github/verify.sh:24-56` and the replay instructions at `README.adoc:38-51`.
I found no references to the retired revision file or promotion scripts outside OpenSpec.

Strict OpenSpec change validation, Bash syntax checks, `bash .github/test-verify.sh`, `ruby .github/coverage.rb` and `ruby .github/test-coverage.rb` passed.
The Ruby suite ran three tests with fourteen assertions.
Git whitespace checks passed for the reviewed range, working tree and index.

I did not run hosted GitHub Actions or independently repeat the Maven build being run by the coordinator.
The effect of moving core main during a hosted run remains unverified.

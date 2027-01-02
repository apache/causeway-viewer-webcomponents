# Standalone viewer verification

Use JDK 21, Maven 3.9.13, Node 26 and npm 11.
Both checks cover the change to verify the viewer against Causeway main.

## MT-1 Development branch compatibility

**Given** a viewer PR or push, or a daily or manual run of Verify standalone viewer.

**When** the hosted run starts and core main moves after checkout.

**Then** inspect the log for one core revision and the viewer revision, with no promotion job or write permission.
Confirm the same checkout supplies both Maven installs.
Hosted execution remains unverified.

Result:

## MT-2 Reproducible snapshot verification

**Given** a disposable clone of core at the logged revision with the viewer disabled and its absolute path in `CAUSEWAY`, start at the logged viewer revision.

**When** running `bash .github/verify.sh "$CAUSEWAY" "$(mktemp -d)"` and then `bash .github/test-verify.sh`.

**Then** confirm the logged revisions and framework version, successful standalone verification and rejection of the simulated version mismatch and upstream failure.
Discard the disposable clone and temporary Maven repository.

Result:

# viewer-agent-skills Specification

## Purpose

Make the shared OpenSpec workflow available in standalone and nested viewer checkouts while keeping verification guidance local to the viewer.

## Requirements

### Requirement: Self-contained viewer skills

The viewer SHALL ship the reviewed skills, standards, supporting resources, notices and lock as ordinary files with no global Causeway skill installation or parent checkout required.

#### Scenario: Clone the viewer independently

- **WHEN** a contributor starts Codex or Pi at the root of a fresh standalone clone
- **THEN** each of the nine shared skills is discoverable once from the viewer and its resources and standards resolve locally
- **AND** no installation command, shared repository checkout or compatibility symlink is required

#### Scenario: Verify the pilot inventory

- **WHEN** the viewer and core pilot consumers use the same shared revision
- **THEN** their lock files and managed contents match and repeating the viewer update produces no changes

### Requirement: Viewer-owned verification guidance

The viewer SHALL keep repository-specific instructions in its own `AGENTS.md` and resolve them consistently across checkout layouts.

#### Scenario: Exercise local workflows

- **WHEN** a contributor uses exploration and review on a disposable viewer change
- **THEN** the agent follows the local workflow and selects the viewer's applicable checks for the change

#### Scenario: Start inside core's viewer submodule

- **WHEN** Codex or Pi starts at the nested viewer pilot root with the same skills also present in core
- **THEN** the harness exposes each shared skill once and uses the viewer's standards and verification instructions
- **AND** the exercise leaves the parent checkout and viewer history intact

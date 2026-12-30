# AGENTS.md

<!-- handoff:learnings:begin -->
## Session Learnings (auto-updated by handoff)

### Key Decisions
- Decision: Recompile classes.dex from Smali — Reason: Resolved critical 'cannot parse package' error caused by hardcoded package references in DEX code mismatching manifest.
- Decision: Use debug.keystore for signing — Reason: Easiest way to provide a valid signature for a modified APK in this environment.
- Decision: Update resources.arsc via Python script — Reason: Injected ProjectCompy name into binary resource table where aapt2 failed.

<!-- handoff:learnings:end -->

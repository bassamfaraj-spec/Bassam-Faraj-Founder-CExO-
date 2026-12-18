# Pending sources (not compiled)

These files are kept out of the framework target because they depend on types that
are not in this repository or its history: `Gameplan`, `StatusUpdate`, `ReleaseNote`,
`KickoffCommandCenter`, and `ReportRefreshTarget`. They appear to come from another
project.

- `AgentOrchestrator.swift`: launch actions, workstreams, owner briefings, and the
  orchestrated launch packet.
- `ExecutionPacketBuilder.swift`: execution packets built from a gameplan, status
  updates, release notes, and a kickoff command center.

Nothing else in the framework uses them. To compile them, add the missing types (or
the module that defines them), then move both files back into
`Bassam Faraj (Founder & CExO)/`.

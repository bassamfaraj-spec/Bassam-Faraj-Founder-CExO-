import Foundation

/// Open, reusable example class for teams working with this module.
/// Provides a simple demonstration and a place to extend shared utilities.
open class SwiftBaseExample {
    public init() {}

    /// Prints a standard message identifying the module and author.
    open func printMessage() {
        print("Hello from SwiftBase by Bassam S Faraj Jr!")
    }
}

/// Open utilities to generate branded documents for teams.
/// These functions write Markdown files using the existing data models and letterheads.
public enum TeamDocumentGenerator {
    /// Writes the founder profile brief.
    @discardableResult
    public static func writeProfile(to directory: URL, bodyOnly: Bool = false) throws -> URL {
        let content = BassamFarajJr.profile.markdownBrief(bodyOnly: bodyOnly)
        let url = directory.appendingPathComponent("Profile_Brief.md")
        try content.data(using: .utf8)?.write(to: url)
        return url
    }

    /// Writes the venture launch brief.
    @discardableResult
    public static func writeVentureLaunch(to directory: URL, bodyOnly: Bool = false) throws -> URL {
        let content = BassamFarajJr.ventureLaunch.markdownBrief(bodyOnly: bodyOnly)
        let url = directory.appendingPathComponent("Venture_Launch_Brief.md")
        try content.data(using: .utf8)?.write(to: url)
        return url
    }

    /// Writes the aerospace portfolio brief.
    @discardableResult
    public static func writeAerospacePortfolio(to directory: URL, bodyOnly: Bool = false) throws -> URL {
        let content = BassamFarajJr.aerospacePortfolio.markdownBrief(bodyOnly: bodyOnly)
        let url = directory.appendingPathComponent("Aerospace_Portfolio_Brief.md")
        try content.data(using: .utf8)?.write(to: url)
        return url
    }

    /// Writes the confidential breakdown.
    @discardableResult
    public static func writeConfidentialBreakdown(to directory: URL, bodyOnly: Bool = false) throws -> URL {
        let content = BassamFarajJr.confidentialBreakdown(bodyOnly: bodyOnly)
        let url = directory.appendingPathComponent("Founder_Portfolio_Confidential.md")
        try Data(content.utf8).write(to: url)
        return url
    }

    @discardableResult
    public static func writeInitiativeLaunchShield(
        to directory: URL,
        focus: String = "Security, launch readiness, and account recovery",
        includeContactRouting: Bool = false,
        bodyOnly: Bool = false
    ) throws -> URL {
        let content = BassamFarajJr.initiativeLaunchShield(
            focus: focus,
            includeContactRouting: includeContactRouting,
            bodyOnly: bodyOnly
        )
        let url = directory.appendingPathComponent("Initiative_Launch_Shield.md")
        try Data(content.utf8).write(to: url)
        return url
    }

    @discardableResult
    public static func writeStealthPrivacyShield(
        to directory: URL,
        bodyOnly: Bool = false
    ) throws -> URL {
        let content = StealthPrivacyShield.standard.markdown(bodyOnly: bodyOnly)
        let url = directory.appendingPathComponent("Stealth_Privacy_Shield.md")
        try Data(content.utf8).write(to: url)
        return url
    }

    @discardableResult
    public static func writeLaunchMobilizationFootprint(
        to directory: URL,
        bodyOnly: Bool = false
    ) throws -> URL {
        let content = LaunchMobilizationFootprint.standard.markdown(bodyOnly: bodyOnly)
        let url = directory.appendingPathComponent("Launch_Mobilization_Footprint.md")
        try Data(content.utf8).write(to: url)
        return url
    }

    @discardableResult
    public static func writeKeelportCascade(
        to directory: URL,
        focus: String = "AR Infusion membership, product cascade, media quality, and AI safety",
        includeAppStoreConnectChecklist: Bool = true,
        includeAdultAndSubstanceSafety: Bool = true,
        bodyOnly: Bool = false
    ) throws -> URL {
        try KeelportCascadeGenerator.write(
            to: directory,
            focus: focus,
            includeAppStoreConnectChecklist: includeAppStoreConnectChecklist,
            includeAdultAndSubstanceSafety: includeAdultAndSubstanceSafety,
            bodyOnly: bodyOnly
        )
    }

    @discardableResult
    public static func writeLegalHandoff(
        to directory: URL,
        focus: String = "ChatGPT, Faraj Law, Faraj Legal, eSign, and A-Z lifetime work handoff",
        bodyOnly: Bool = false
    ) throws -> URL {
        try KeelportCascadeGenerator.writeLegalHandoff(
            to: directory,
            focus: focus,
            bodyOnly: bodyOnly
        )
    }

    @discardableResult
    public static func writeHiResMediaEngineeringHandoff(
        to directory: URL,
        request: MediaRenderRequest
    ) throws -> URL {
        try HiResEngineeringHandoffGenerator.write(to: directory, request: request)
    }


    @discardableResult
    public static func writeRealtimeCommunicationHandoff(
        to directory: URL,
        request: LiveCommunicationRequest
    ) throws -> URL {
        try RealtimeCommunicationHandoffGenerator.write(to: directory, request: request)
    }

    @discardableResult
    public static func writeGlobalProductLineComingSoon(
        to directory: URL,
        focus: String,
        cohortSize: Int,
        bodyOnly: Bool = false
    ) throws -> URL {
        let cleanFocus = focus.trimmingCharacters(in: .whitespacesAndNewlines)
        let resolvedFocus = cleanFocus.isEmpty ? "On-demand live interaction across hardware, software, apps, and services" : cleanFocus
        let resolvedCohort = max(25, cohortSize)

        let body = [
            "# Global Product Line — Coming Soon",
            "",
            "Primary focus: \(resolvedFocus)",
            "Pilot cohort target: \(resolvedCohort) participants",
            "",
            "## Product Tracks",
            "- Hardware: creator-ready capture profiles with capability-gated 20K/24K paths.",
            "- Software: realtime orchestration and reliability telemetry across sessions.",
            "- Apps: user-facing flows for live video, text chat, and on-demand voice.",
            "- Services: onboarding, moderation, support, and launch operations for pilot users.",
            "",
            "## Coming-Soon Interaction Promise",
            "- Live interaction rooms for direct audience engagement.",
            "- Real-time text channels synchronized with video sessions.",
            "- On-demand voice captures and replay for asynchronous follow-through.",
            "- Progressive rollout gates to maintain quality and safety.",
            "",
            "## Commercial Readiness",
            "- Launch with early access cohort and measured expansion.",
            "- Publish transparent capability tiers by device class.",
            "- Keep abuse controls, privacy boundaries, and escalation routes active from day one.",
            "",
            "## Status",
            "- Marked as COMING SOON while pilot interactions validate reliability, quality, and user fit."
        ].joined(separator: "\n")

        let content: String
        if bodyOnly {
            content = body
        } else {
            let letterhead = Letterhead(
                style: BrandPalette.phoenixHovan,
                kind: .program,
                subtitle: "Global Product Line Launch",
                disclaimer: nil
            )
            content = DocumentBranding.prependLetterhead(body, letterhead: letterhead)
        }

        let url = directory.appendingPathComponent("Global_Product_Line_Coming_Soon.md")
        try Data(content.utf8).write(to: url)
        return url
    }

    @discardableResult
    public static func writePilotInteractionRunbook(
        to directory: URL,
        focus: String,
        cohortSize: Int,
        bodyOnly: Bool = false
    ) throws -> URL {
        let cleanFocus = focus.trimmingCharacters(in: .whitespacesAndNewlines)
        let resolvedFocus = cleanFocus.isEmpty ? "On-demand live pilot interactions" : cleanFocus
        let resolvedCohort = max(25, cohortSize)

        let body = [
            "# Pilot Interaction Runbook",
            "",
            "Focus: \(resolvedFocus)",
            "Cohort size: \(resolvedCohort)",
            "",
            "## Pilot Objectives",
            "- Validate end-to-end live interaction quality for video, text, and voice.",
            "- Measure join success, retention, response latency, and content quality.",
            "- Collect direct user feedback for product-line readiness.",
            "",
            "## Invite and Activation",
            "- Step 1: Recruit pilot users from trusted community and partner channels.",
            "- Step 2: Grant early-access onboarding instructions and usage expectations.",
            "- Step 3: Run orientation sessions and publish support hours.",
            "",
            "## Live Session Playbook",
            "- Start with 30-minute hosted sessions and moderated Q&A.",
            "- Keep one facilitator for chat and one for voice/video moderation.",
            "- Capture issue logs and feature requests in-session.",
            "",
            "## Success Gates",
            "- 95%+ join success across pilot sessions.",
            "- <3% unplanned drop rate per session.",
            "- 80%+ positive pilot feedback on interaction quality.",
            "",
            "## Exit to Coming-Soon Launch",
            "- Publish highlights, known limits, and next rollout window.",
            "- Convert pilot proof points into product-line coming-soon assets."
        ].joined(separator: "\n")

        let content: String
        if bodyOnly {
            content = body
        } else {
            let letterhead = Letterhead(
                style: BrandPalette.phoenixHovan,
                kind: .program,
                subtitle: "Pilot Interaction Operations",
                disclaimer: nil
            )
            content = DocumentBranding.prependLetterhead(body, letterhead: letterhead)
        }

        let url = directory.appendingPathComponent("Pilot_Interaction_Runbook.md")
        try Data(content.utf8).write(to: url)
        return url
    }

    @discardableResult
    public static func writeRoomScaleARInfusionBlueprint(
        to directory: URL,
        roomName: String,
        wifiAlias: String,
        focus: String,
        bodyOnly: Bool = false
    ) throws -> URL {
        let resolvedRoom = roomName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Main Experience Room" : roomName.trimmingCharacters(in: .whitespacesAndNewlines)
        let resolvedWifi = wifiAlias.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Primary Wi-Fi" : wifiAlias.trimmingCharacters(in: .whitespacesAndNewlines)
        let resolvedFocus = focus.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "AR Infused experience and lifestyle operations" : focus.trimmingCharacters(in: .whitespacesAndNewlines)

        let body = [
            "# Room-Scale AR Infusion Blueprint",
            "",
            "Room: \(resolvedRoom)",
            "Wi-Fi domain: \(resolvedWifi)",
            "Focus: \(resolvedFocus)",
            "",
            "## Environment Foundation",
            "- Define interaction zones (entry, host zone, collaboration zone, demo zone).",
            "- Assign dedicated SSID/VLAN policy for live session traffic and moderation services.",
            "- Keep QoS priority on live video, voice, signaling, and control channels.",
            "",
            "## Experience Stack",
            "- AR overlays: session prompts, context cards, and guided actions.",
            "- Live channels: synchronized video, text chat, and on-demand voice notes.",
            "- Presence system: host controls, private-room access, and role-based permissions.",
            "",
            "## Safety and Privacy",
            "- Require private-access invitations before session join.",
            "- Keep participant identity, recordings, and sensitive telemetry in protected storage.",
            "- Maintain emergency moderation controls for mute, remove, lock, and close.",
            "",
            "## Launch Sequence",
            "- Phase 1: Internal setup and dry-run rehearsals.",
            "- Phase 2: Private pilot sessions with trusted participants.",
            "- Phase 3: Coming-soon showcase and controlled scale-up."
        ].joined(separator: "\n")

        let content: String
        if bodyOnly {
            content = body
        } else {
            let letterhead = Letterhead(
                style: BrandPalette.phoenixHovan,
                kind: .program,
                subtitle: "Room and Wi-Fi AR Deployment",
                disclaimer: nil
            )
            content = DocumentBranding.prependLetterhead(body, letterhead: letterhead)
        }

        let url = directory.appendingPathComponent("Room_Scale_AR_Infusion_Blueprint.md")
        try Data(content.utf8).write(to: url)
        return url
    }

    @discardableResult
    public static func writePrivateJoinProtocol(
        to directory: URL,
        roomName: String,
        capacity: Int,
        bodyOnly: Bool = false
    ) throws -> URL {
        let resolvedRoom = roomName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Main Experience Room" : roomName.trimmingCharacters(in: .whitespacesAndNewlines)
        let resolvedCapacity = max(10, capacity)

        let body = [
            "# Private Join Protocol",
            "",
            "Room: \(resolvedRoom)",
            "Private participant capacity: \(resolvedCapacity)",
            "",
            "## Access Model",
            "- Invite-only onboarding with role assignment (host, moderator, participant).",
            "- Single-use or expiring private links with revocation controls.",
            "- Device trust checks before access to live channels.",
            "",
            "## Session Privacy Controls",
            "- Private room lock/unlock state under host authority.",
            "- Disable public discovery and unauthorized sharing by default.",
            "- Recordings and transcripts remain permission-gated.",
            "",
            "## Participant Workflow",
            "- Step 1: Accept private invite and complete onboarding checklist.",
            "- Step 2: Join orientation room and verify audio/video/text pathways.",
            "- Step 3: Enter live pilot room and follow moderation protocol.",
            "",
            "## Compliance Baseline",
            "- Consent notice before recording or transcript retention.",
            "- Clear policy for abuse, escalation, and removal procedures."
        ].joined(separator: "\n")

        let content: String
        if bodyOnly {
            content = body
        } else {
            let letterhead = Letterhead(
                style: BrandPalette.phoenixHovan,
                kind: .program,
                subtitle: "Private Access Operations",
                disclaimer: nil
            )
            content = DocumentBranding.prependLetterhead(body, letterhead: letterhead)
        }

        let url = directory.appendingPathComponent("Private_Join_Protocol.md")
        try Data(content.utf8).write(to: url)
        return url
    }

    @discardableResult
    public static func writeAutonomousWorkflowCadence(
        to directory: URL,
        focus: String,
        bodyOnly: Bool = false
    ) throws -> URL {
        let resolvedFocus = focus.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Autonomous and automatic workflows for business and personal operations" : focus.trimmingCharacters(in: .whitespacesAndNewlines)

        let body = [
            "# Autonomous Workflow Cadence",
            "",
            "Focus: \(resolvedFocus)",
            "",
            "## Core Automations",
            "- Daily health checks for media pipeline, room access, and private join flow.",
            "- Scheduled testing reports with pass/fail and regression notes.",
            "- On-demand runbook refresh before major live sessions.",
            "",
            "## Lifestyle and Work Integration",
            "- Morning launch brief: priorities, risk checks, and scheduled sessions.",
            "- Midday checkpoint: participant engagement and quality metrics.",
            "- End-of-day summary: wins, blockers, and next-action queue.",
            "",
            "## Apple ID and Account Boundary Note",
            "- Do not embed credentials directly in docs or source control.",
            "- Use approved Apple and provider APIs, account permissions, and secure key storage.",
            "",
            "## Reporting Cadence",
            "- Regular updates: daily automated testing summaries.",
            "- As-needed updates: manual trigger for immediate status and diagnostics."
        ].joined(separator: "\n")

        let content: String
        if bodyOnly {
            content = body
        } else {
            let letterhead = Letterhead(
                style: BrandPalette.phoenixHovan,
                kind: .program,
                subtitle: "Autonomous Workflow Operations",
                disclaimer: nil
            )
            content = DocumentBranding.prependLetterhead(body, letterhead: letterhead)
        }

        let url = directory.appendingPathComponent("Autonomous_Workflow_Cadence.md")
        try Data(content.utf8).write(to: url)
        return url
    }

    @discardableResult
    public static func writeRoomScaleARRolloutBundle(
        to directory: URL,
        roomName: String,
        wifiAlias: String,
        focus: String,
        privateCapacity: Int,
        bodyOnly: Bool = false
    ) throws -> [URL] {
        [
            try writeRoomScaleARInfusionBlueprint(
                to: directory,
                roomName: roomName,
                wifiAlias: wifiAlias,
                focus: focus,
                bodyOnly: bodyOnly
            ),
            try writePrivateJoinProtocol(
                to: directory,
                roomName: roomName,
                capacity: privateCapacity,
                bodyOnly: bodyOnly
            ),
            try writeAutonomousWorkflowCadence(
                to: directory,
                focus: focus,
                bodyOnly: bodyOnly
            )
        ]
    }

    /// Generates all standard documents and returns their file URLs.
    @discardableResult
    public static func generateAll(to directory: URL, bodyOnly: Bool = false) throws -> [URL] {
        var urls: [URL] = []
        urls.append(try writeProfile(to: directory, bodyOnly: bodyOnly))
        urls.append(try writeVentureLaunch(to: directory, bodyOnly: bodyOnly))
        urls.append(try writeAerospacePortfolio(to: directory, bodyOnly: bodyOnly))
        urls.append(try writeConfidentialBreakdown(to: directory, bodyOnly: bodyOnly))
        urls.append(try writeInitiativeLaunchShield(to: directory, bodyOnly: bodyOnly))
        urls.append(try writeStealthPrivacyShield(to: directory, bodyOnly: bodyOnly))
        urls.append(try writeLaunchMobilizationFootprint(to: directory, bodyOnly: bodyOnly))
        urls.append(try writeKeelportCascade(to: directory, bodyOnly: bodyOnly))
        urls.append(try writeLegalHandoff(to: directory, bodyOnly: bodyOnly))
        return urls
    }
}

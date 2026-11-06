import Foundation
#if canImport(FoundationModels)
import FoundationModels
#endif

#if canImport(FoundationModels)
@available(iOS 26.0, macOS 26.0, *)
struct GenerateDocsTool: Tool {
    let name = "generateDocuments"
    let description = "Generate the standard founder documents."

    @Generable
    struct Arguments {
        @Guide(description: "Body only")
        var bodyOnly: Bool
    }

    func call(arguments: Arguments) async throws -> String {
        let summary = bodyOnlySummary(arguments.bodyOnly)
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: .assistantGenerateDocs, object: nil, userInfo: [AssistantActionKeys.bodyOnly: arguments.bodyOnly])
        }
        return "Preparing to generate all docs. \(summary)"
    }

    private func bodyOnlySummary(_ flag: Bool) -> String { flag ? "Body only enabled." : "Using letterhead." }
}

@available(iOS 26.0, macOS 26.0, *)
struct CreateInvoiceTool: Tool {
    let name = "createInvoice"
    let description = "Create an hourly invoice."

    @Generable
    struct Arguments {
        @Guide(description: "Client name")
        var billToName: String

        @Guide(description: "Billable hours")
        var hours: Double

        @Guide(description: "Hourly rate")
        var hourlyRate: Double
    }

    func call(arguments: Arguments) async throws -> String {
        let h = arguments.hours
        let r = arguments.hourlyRate
        let amount = h * r
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: .assistantCreateInvoice, object: nil, userInfo: [
                AssistantActionKeys.billToName: arguments.billToName,
                AssistantActionKeys.hours: arguments.hours,
                AssistantActionKeys.hourlyRate: arguments.hourlyRate
            ])
        }
        return "Invoice prepared for \(arguments.billToName): \(h)h @ \(r) = \(String(format: "%.2f", amount)). Open the app to finalize."
    }
}

@available(iOS 26.0, macOS 26.0, *)
struct RestoreVerifyTool: Tool {
    let name = "restoreVerifyPurchases"
    let description = "Restore and verify App Store purchases."

    @Generable
    struct Arguments {}

    func call(arguments: Arguments) async throws -> String {
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: .assistantRestoreVerify, object: nil)
        }
        return "Starting restore and verify. Open the app to view status."
    }
}

@available(iOS 26.0, macOS 26.0, *)
struct RunInitiativeTool: Tool {
    let name = "runInitiative"
    let description = "Create the Initiative launch and security shield checklist."

    @Generable
    struct Arguments {
        @Guide(description: "Primary focus")
        var focus: String

        @Guide(description: "Include contact routing")
        var includeContactRouting: Bool
    }

    func call(arguments: Arguments) async throws -> String {
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: .assistantRunInitiative, object: nil, userInfo: [
                AssistantActionKeys.focus: arguments.focus,
                AssistantActionKeys.includeContactRouting: arguments.includeContactRouting
            ])
        }
        return "Initiative launch and security shield plan queued for \(arguments.focus)."
    }
}

@available(iOS 26.0, macOS 26.0, *)
struct GenerateStealthPrivacyShieldTool: Tool {
    let name = "generateStealthPrivacyShield"
    let description = "Create the Stealth Privacy Shield checklist for personal and business technology."

    @Generable
    struct Arguments {
        @Guide(description: "Body only")
        var bodyOnly: Bool
    }

    func call(arguments: Arguments) async throws -> String {
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: .assistantGenerateStealthPrivacyShield, object: nil, userInfo: [
                AssistantActionKeys.bodyOnly: arguments.bodyOnly
            ])
        }
        return "Stealth Privacy Shield generation queued. \(bodyOnlySummary(arguments.bodyOnly))"
    }

    private func bodyOnlySummary(_ flag: Bool) -> String { flag ? "Body only enabled." : "Using letterhead." }
}

@available(iOS 26.0, macOS 26.0, *)
struct GenerateLaunchMobilizationFootprintTool: Tool {
    let name = "generateLaunchMobilizationFootprint"
    let description = "Create the launch mobilization footprint for debug, pre-release, testing, creator activation, and recruiting."

    @Generable
    struct Arguments {
        @Guide(description: "Body only")
        var bodyOnly: Bool
    }

    func call(arguments: Arguments) async throws -> String {
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: .assistantGenerateLaunchMobilizationFootprint, object: nil, userInfo: [
                AssistantActionKeys.bodyOnly: arguments.bodyOnly
            ])
        }
        return "Launch mobilization footprint generation queued. \(bodyOnlySummary(arguments.bodyOnly))"
    }

    private func bodyOnlySummary(_ flag: Bool) -> String { flag ? "Body only enabled." : "Using letterhead." }
}

@available(iOS 26.0, macOS 26.0, *)
struct GenerateKeelportCascadeTool: Tool {
    let name = "generateKeelportCascade"
    let description = "Create the Keelport AR Infusion cascade and membership category plan."

    @Generable
    struct Arguments {
        @Guide(description: "Primary focus")
        var focus: String

        @Guide(description: "App Store Connect checklist")
        var includeAppStoreConnectChecklist: Bool

        @Guide(description: "Adult and substance safety")
        var includeAdultAndSubstanceSafety: Bool
    }

    func call(arguments: Arguments) async throws -> String {
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: .assistantGenerateKeelportCascade, object: nil, userInfo: [
                AssistantActionKeys.focus: arguments.focus,
                AssistantActionKeys.includeAppStoreConnectChecklist: arguments.includeAppStoreConnectChecklist,
                AssistantActionKeys.includeAdultAndSubstanceSafety: arguments.includeAdultAndSubstanceSafety
            ])
        }
        return "Keelport AR Infusion cascade plan queued for \(arguments.focus)."
    }
}

@available(iOS 26.0, macOS 26.0, *)
struct GenerateHiResHandoffTool: Tool {
    let name = "generateHiResHandoff"
    let description = "Create a hi-res rendering/compression engineering handoff with FaceTime and video-chat rollout details."

    @Generable
    struct Arguments {
        @Guide(description: "Target platform")
        var platform: String

        @Guide(description: "Quality profile (4K, 5K, 10K, 84MP, 20K, 24K)")
        var profile: String

        @Guide(description: "Quality goal (Quality First, Size First, Balanced)")
        var qualityGoal: String

        @Guide(description: "Output format (HEIF, JPEG, PNG, H.265, ProRes)")
        var format: String

        @Guide(description: "Enhancement filter (Natural, Remarkable, Cinematic Full Range, Noise Guard)")
        var filter: String

        @Guide(description: "FaceTime integration enabled")
        var faceTimeIntegration: Bool

        @Guide(description: "Video chat integration enabled")
        var videoChatIntegration: Bool

        @Guide(description: "Early access only")
        var earlyAccessOnly: Bool
    }

    func call(arguments: Arguments) async throws -> String {
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: .assistantGenerateHiResHandoff, object: nil, userInfo: [
                AssistantActionKeys.mediaPlatform: arguments.platform,
                AssistantActionKeys.mediaProfile: arguments.profile,
                AssistantActionKeys.mediaQualityGoal: arguments.qualityGoal,
                AssistantActionKeys.mediaFormat: arguments.format,
                AssistantActionKeys.mediaFilter: arguments.filter,
                AssistantActionKeys.faceTimeIntegration: arguments.faceTimeIntegration,
                AssistantActionKeys.videoChatIntegration: arguments.videoChatIntegration,
                AssistantActionKeys.mediaEarlyAccessOnly: arguments.earlyAccessOnly
            ])
        }
        return "Hi-res engineering handoff queued for \(arguments.platform), \(arguments.profile), \(arguments.qualityGoal), \(arguments.format), filter \(arguments.filter)."
    }
}

@available(iOS 26.0, macOS 26.0, *)
struct GenerateRealtimeCommunicationHandoffTool: Tool {
    let name = "generateRealtimeCommunicationHandoff"
    let description = "Create a realtime communication handoff for live video, text chat, and on-demand voice."

    @Generable
    struct Arguments {
        @Guide(description: "Channels as comma-separated names (Live Video, Real-Time Text Chat, On-Demand Voice)")
        var channels: String

        @Guide(description: "Minimum video profile (10K, 84MP, 20K, 24K)")
        var minimumVideoProfile: String

        @Guide(description: "Latency tier (Ultra-Low Latency, Low Latency, Balanced)")
        var latencyTier: String

        @Guide(description: "Enhancement filter")
        var filter: String

        @Guide(description: "Realtime enabled")
        var realtimeEnabled: Bool

        @Guide(description: "On-demand replay enabled")
        var onDemandReplayEnabled: Bool

        @Guide(description: "Maximum participants")
        var maximumParticipants: Int
    }

    func call(arguments: Arguments) async throws -> String {
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: .assistantGenerateRealtimeCommunicationHandoff, object: nil, userInfo: [
                AssistantActionKeys.liveChannels: arguments.channels,
                AssistantActionKeys.liveMinimumVideoProfile: arguments.minimumVideoProfile,
                AssistantActionKeys.liveLatencyTier: arguments.latencyTier,
                AssistantActionKeys.mediaFilter: arguments.filter,
                AssistantActionKeys.liveRealtimeEnabled: arguments.realtimeEnabled,
                AssistantActionKeys.liveOnDemandReplayEnabled: arguments.onDemandReplayEnabled,
                AssistantActionKeys.liveMaximumParticipants: arguments.maximumParticipants
            ])
        }
        return "Realtime communication handoff queued with channels [\(arguments.channels)] at minimum profile \(arguments.minimumVideoProfile)."
    }
}

@available(iOS 26.0, macOS 26.0, *)
struct RunRoomScaleARRolloutTool: Tool {
    let name = "runRoomScaleARRollout"
    let description = "Generate room and Wi-Fi AR infusion rollout docs with private join and autonomous workflow plans."

    @Generable
    struct Arguments {
        @Guide(description: "Room name")
        var roomName: String

        @Guide(description: "Wi-Fi alias")
        var wifiAlias: String

        @Guide(description: "Private join capacity")
        var privateJoinCapacity: Int

        @Guide(description: "Experience focus")
        var focus: String
    }

    func call(arguments: Arguments) async throws -> String {
        let capacity = max(10, arguments.privateJoinCapacity)
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: .assistantRunRoomScaleARRollout, object: nil, userInfo: [
                AssistantActionKeys.roomName: arguments.roomName,
                AssistantActionKeys.wifiAlias: arguments.wifiAlias,
                AssistantActionKeys.privateJoinCapacity: capacity,
                AssistantActionKeys.pilotFocus: arguments.focus
            ])
        }
        return "Room-scale AR rollout queued for \(arguments.roomName) on \(arguments.wifiAlias) with private capacity \(capacity)."
    }
}

@available(iOS 26.0, macOS 26.0, *)
struct RunGlobalPilotLaunchTool: Tool {
    let name = "runGlobalPilotLaunch"
    let description = "Run all next steps for a coming-soon product-line pilot launch package."

    @Generable
    struct Arguments {
        @Guide(description: "Pilot focus")
        var focus: String

        @Guide(description: "Pilot cohort size")
        var cohortSize: Int
    }

    func call(arguments: Arguments) async throws -> String {
        let resolvedCohort = max(25, arguments.cohortSize)
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: .assistantRunGlobalPilotLaunch, object: nil, userInfo: [
                AssistantActionKeys.pilotFocus: arguments.focus,
                AssistantActionKeys.pilotCohortSize: resolvedCohort
            ])
        }
        return "Global pilot launch queued for cohort \(resolvedCohort) with focus: \(arguments.focus)."
    }
}

@available(iOS 26.0, macOS 26.0, *)
struct RunSystemCleanSweepTool: Tool {
    let name = "runSystemCleanSweep"
    let description = "Run a local clean sweep that removes generated files, clears app caches, and records a cleanup report."

    @Generable
    struct Arguments {
        @Guide(description: "Delete generated markdown files")
        var cleanupGeneratedFiles: Bool

        @Guide(description: "Clear cached entitlement list")
        var cleanupCachedEntitlements: Bool

        @Guide(description: "Clear assistant message history")
        var cleanupAssistantMessages: Bool

        @Guide(description: "Reset media UI state to defaults")
        var cleanupResetMediaState: Bool

        @Guide(description: "Generate cleanup report markdown")
        var cleanupRecordReport: Bool
    }

    func call(arguments: Arguments) async throws -> String {
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: .assistantRunSystemCleanSweep, object: nil, userInfo: [
                AssistantActionKeys.cleanupGeneratedFiles: arguments.cleanupGeneratedFiles,
                AssistantActionKeys.cleanupCachedEntitlements: arguments.cleanupCachedEntitlements,
                AssistantActionKeys.cleanupAssistantMessages: arguments.cleanupAssistantMessages,
                AssistantActionKeys.cleanupResetMediaState: arguments.cleanupResetMediaState,
                AssistantActionKeys.cleanupRecordReport: arguments.cleanupRecordReport
            ])
        }
        return "System clean sweep queued. Generated files: \(arguments.cleanupGeneratedFiles ? "remove" : "keep"); caches: \(arguments.cleanupCachedEntitlements ? "clear" : "keep")."
    }
}

#endif

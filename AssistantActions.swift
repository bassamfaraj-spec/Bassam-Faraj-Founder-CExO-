import Foundation

extension Notification.Name {
    static let assistantGenerateDocs = Notification.Name("assistant.generateDocs")
    static let assistantCreateInvoice = Notification.Name("assistant.createInvoice")
    static let assistantRestoreVerify = Notification.Name("assistant.restoreVerify")
    static let assistantRunInitiative = Notification.Name("assistant.runInitiative")
    static let assistantGenerateStealthPrivacyShield = Notification.Name("assistant.generateStealthPrivacyShield")
    static let assistantGenerateLaunchMobilizationFootprint = Notification.Name("assistant.generateLaunchMobilizationFootprint")
    static let assistantGenerateKeelportCascade = Notification.Name("assistant.generateKeelportCascade")
    static let assistantGenerateHiResHandoff = Notification.Name("assistant.generateHiResHandoff")
    static let assistantGenerateRealtimeCommunicationHandoff = Notification.Name("assistant.generateRealtimeCommunicationHandoff")
    static let assistantRunSystemCleanSweep = Notification.Name("assistant.runSystemCleanSweep")
    static let assistantRunGlobalPilotLaunch = Notification.Name("assistant.runGlobalPilotLaunch")
    static let assistantRunRoomScaleARRollout = Notification.Name("assistant.runRoomScaleARRollout")
}

enum AssistantActionKeys {
    static let bodyOnly = "bodyOnly"
    static let billToName = "billToName"
    static let hours = "hours"
    static let hourlyRate = "hourlyRate"
    static let focus = "focus"
    static let includeContactRouting = "includeContactRouting"
    static let includeAppStoreConnectChecklist = "includeAppStoreConnectChecklist"
    static let includeAdultAndSubstanceSafety = "includeAdultAndSubstanceSafety"
    static let mediaPlatform = "mediaPlatform"
    static let mediaProfile = "mediaProfile"
    static let mediaQualityGoal = "mediaQualityGoal"
    static let mediaFormat = "mediaFormat"
    static let mediaFilter = "mediaFilter"
    static let faceTimeIntegration = "faceTimeIntegration"
    static let videoChatIntegration = "videoChatIntegration"
    static let mediaEarlyAccessOnly = "mediaEarlyAccessOnly"
    static let liveChannels = "liveChannels"
    static let liveMinimumVideoProfile = "liveMinimumVideoProfile"
    static let liveLatencyTier = "liveLatencyTier"
    static let liveRealtimeEnabled = "liveRealtimeEnabled"
    static let liveOnDemandReplayEnabled = "liveOnDemandReplayEnabled"
    static let liveMaximumParticipants = "liveMaximumParticipants"
    static let cleanupGeneratedFiles = "cleanupGeneratedFiles"
    static let cleanupCachedEntitlements = "cleanupCachedEntitlements"
    static let cleanupAssistantMessages = "cleanupAssistantMessages"
    static let cleanupResetMediaState = "cleanupResetMediaState"
    static let cleanupRecordReport = "cleanupRecordReport"
    static let pilotFocus = "pilotFocus"
    static let pilotCohortSize = "pilotCohortSize"
    static let roomName = "roomName"
    static let wifiAlias = "wifiAlias"
    static let privateJoinCapacity = "privateJoinCapacity"
}

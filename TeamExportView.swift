import SwiftUI
import Foundation
import StoreKit
import Combine

public struct TeamExportView: View {
    @State private var exportDirectory: URL = URL(fileURLWithPath: NSTemporaryDirectory(), isDirectory: true)
    @State private var bodyOnly: Bool = false
    @State private var billToName: String = "Client Name"
    @State private var hours: String = "8.0"
    @State private var hourlyRate: String = "250"
    @State private var statusMessage: String = ""
    @State private var grantedProducts: [String] = []
    @State private var hasBootRefreshed: Bool = false
    @State private var showingAssistant = false
    @State private var mediaPlatform: MediaTargetPlatform = .iOS
    @State private var mediaProfile: MediaQualityProfile = .ultraHD20K
    @State private var mediaQualityGoal: MediaQualityGoal = .qualityFirst
    @State private var mediaOutputFormat: MediaOutputFormat = .heif
    @State private var mediaFilter: MediaEnhancementFilter = .remarkable
    @State private var faceTimeIntegration: Bool = true
    @State private var videoChatIntegration: Bool = true
    @State private var mediaEarlyAccessOnly: Bool = true
    @State private var mediaJobProgress: Double = 0
    @State private var mediaJobID: UUID?
    @State private var liveVideoEnabled: Bool = true
    @State private var liveTextEnabled: Bool = true
    @State private var liveVoiceEnabled: Bool = true
    @State private var liveMinimumVideoProfile: MediaQualityProfile = .ultraHD20K
    @State private var liveLatencyTier: LiveCommunicationLatencyTier = .low
    @State private var liveRealtimeEnabled: Bool = true
    @State private var liveOnDemandReplayEnabled: Bool = true
    @State private var liveMaximumParticipants: String = "500"
    @State private var cleanupGeneratedFiles: Bool = true
    @State private var cleanupCachedEntitlements: Bool = true
    @State private var cleanupAssistantMessages: Bool = false
    @State private var cleanupResetMediaState: Bool = true
    @State private var cleanupRecordReport: Bool = true
    @State private var pilotFocus: String = "On-demand live interaction across hardware, software, apps, and services"
    @State private var pilotCohortSize: String = "150"
    @State private var roomName: String = "Main Experience Room"
    @State private var wifiAlias: String = "Primary Wi-Fi"
    @State private var privateJoinCapacity: String = "50"

    public init() {}

    public var body: some View {
        VStack {
            Form {
                Section("Documents") {
                    Toggle("Body only (no letterhead)", isOn: $bodyOnly)
                    Button("Generate All Docs") { generateAllDocs() }
                    Button("Run Initiative Launch Shield") {
                        runInitiative(focus: "Security, launch readiness, and account recovery")
                    }
                    Button("Create Stealth Privacy Shield") { generateStealthPrivacyShield() }
                    Button("Create Launch Mobilization Footprint") { generateLaunchMobilizationFootprint() }
                    Button("Create AR Infusion Membership Cascade") {
                        generateKeelportCascade()
                    }
                    Button("Create ChatGPT Legal eSign Handoff") {
                        generateLegalHandoff()
                    }
                    Button("Run Global Pilot Launch (Coming Soon)") {
                        runGlobalPilotLaunch()
                    }
                    Button("Run Room + Wi-Fi AR Rollout") {
                        runRoomScaleARRollout()
                    }
                    Button("Restore & Verify Purchases") { Task { await restoreAndVerify() } }
                    Button("Manage Subscriptions") { manageSubscriptions() }
                    Button("Ask Phoenix Assistant") { showingAssistant = true }
                }

                Section("Invoice — Get Paid Today") {
                    TextField("Bill To Name", text: $billToName)
                    TextField("Hours", text: $hours)
                        .keyboardType(.decimalPad)
                    TextField("Hourly Rate", text: $hourlyRate)
                        .keyboardType(.decimalPad)
                    Button("Create Hourly Invoice") { createInvoice() }
                }

                Section("Hi-Res Rendering and Integrations") {
                    Picker("Target Platform", selection: $mediaPlatform) {
                        ForEach(MediaTargetPlatform.allCases) { platform in
                            Text(platform.rawValue).tag(platform)
                        }
                    }
                    Picker("Quality Profile", selection: $mediaProfile) {
                        ForEach(MediaQualityProfile.allCases) { profile in
                            Text(profile.rawValue).tag(profile)
                        }
                    }
                    Picker("Quality Goal", selection: $mediaQualityGoal) {
                        ForEach(MediaQualityGoal.allCases) { goal in
                            Text(goal.rawValue).tag(goal)
                        }
                    }
                    Picker("Output Format", selection: $mediaOutputFormat) {
                        ForEach(MediaOutputFormat.allCases) { format in
                            Text(format.rawValue).tag(format)
                        }
                    }
                    Picker("Enhancement Filter", selection: $mediaFilter) {
                        ForEach(MediaEnhancementFilter.allCases) { filter in
                            Text(filter.rawValue).tag(filter)
                        }
                    }
                    Toggle("FaceTime integration", isOn: $faceTimeIntegration)
                    Toggle("Video chat integration", isOn: $videoChatIntegration)
                    Toggle("Early access only", isOn: $mediaEarlyAccessOnly)
                    Button("Create Hi-Res Engineering Handoff") { createHiResEngineeringHandoff() }
                    Button("Queue Hi-Res Background Processing") { Task { await queueHiResBackgroundProcessing() } }
                    if mediaJobID != nil {
                        ProgressView(value: mediaJobProgress)
                    }
                }

                Section("Realtime Communication (Video/Text/Voice)") {
                    Toggle("Live video", isOn: $liveVideoEnabled)
                    Toggle("Realtime text chat", isOn: $liveTextEnabled)
                    Toggle("On-demand voice", isOn: $liveVoiceEnabled)
                    Picker("Minimum Video Profile", selection: $liveMinimumVideoProfile) {
                        ForEach(MediaQualityProfile.allCases) { profile in
                            Text(profile.rawValue).tag(profile)
                        }
                    }
                    Picker("Latency Tier", selection: $liveLatencyTier) {
                        ForEach(LiveCommunicationLatencyTier.allCases) { tier in
                            Text(tier.rawValue).tag(tier)
                        }
                    }
                    Toggle("Realtime enabled", isOn: $liveRealtimeEnabled)
                    Toggle("On-demand replay enabled", isOn: $liveOnDemandReplayEnabled)
                    TextField("Maximum participants", text: $liveMaximumParticipants)
                        .keyboardType(.numberPad)
                    Button("Create Realtime Communication Handoff") {
                        createRealtimeCommunicationHandoff()
                    }
                }

                Section("System Clean Sweep") {
                    Toggle("Delete generated markdown files", isOn: $cleanupGeneratedFiles)
                    Toggle("Clear cached entitlements", isOn: $cleanupCachedEntitlements)
                    Toggle("Clear assistant conversation view", isOn: $cleanupAssistantMessages)
                    Toggle("Reset media and communication defaults", isOn: $cleanupResetMediaState)
                    Toggle("Write cleanup report", isOn: $cleanupRecordReport)
                    Button("Run Full Clean Sweep") {
                        runSystemCleanSweep()
                    }
                }

                Section("Pilot Launch — Product Line Coming Soon") {
                    TextField("Pilot focus", text: $pilotFocus)
                    TextField("Pilot cohort size", text: $pilotCohortSize)
                        .keyboardType(.numberPad)
                    Button("Run All Next Steps for Pilot Launch") {
                        runGlobalPilotLaunch()
                    }
                }

                Section("Room + Wi-Fi AR Infusion") {
                    TextField("Room name", text: $roomName)
                    TextField("Wi-Fi alias", text: $wifiAlias)
                    TextField("Private join capacity", text: $privateJoinCapacity)
                        .keyboardType(.numberPad)
                    Button("Generate Room/Wi-Fi AR Rollout Pack") {
                        runRoomScaleARRollout()
                    }
                }

                if !statusMessage.isEmpty {
                    Section("Status") {
                        Text(statusMessage)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }

                if !grantedProducts.isEmpty {
                    Section("Entitlements") {
                        ForEach(grantedProducts, id: \.self) { product in
                            Text(product)
                        }
                    }
                }
            }
        }
        .sheet(isPresented: $showingAssistant) {
            NavigationStack {
                AssistantView()
            }
        }
        .task {
            if !hasBootRefreshed {
                hasBootRefreshed = true
                await loadCachedEntitlements()
                await refreshGrantedFromBackend()
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: .assistantGenerateDocs)) { note in
            if let body = note.userInfo?[AssistantActionKeys.bodyOnly] as? Bool {
                bodyOnly = body
            }
            generateAllDocs()
        }
        .onReceive(NotificationCenter.default.publisher(for: .assistantCreateInvoice)) { note in
            if let name = note.userInfo?[AssistantActionKeys.billToName] as? String {
                billToName = name
            }
            if let h = note.userInfo?[AssistantActionKeys.hours] as? Double {
                hours = String(h)
            }
            if let r = note.userInfo?[AssistantActionKeys.hourlyRate] as? Double {
                hourlyRate = String(r)
            }
            createInvoice()
        }
        .onReceive(NotificationCenter.default.publisher(for: .assistantRestoreVerify)) { _ in
            Task { await restoreAndVerify() }
        }
        .onReceive(NotificationCenter.default.publisher(for: .assistantRunInitiative)) { note in
            let focus = note.userInfo?[AssistantActionKeys.focus] as? String
            let includeContactRouting = note.userInfo?[AssistantActionKeys.includeContactRouting] as? Bool ?? false
            runInitiative(
                focus: focus ?? "Security, launch readiness, and account recovery",
                includeContactRouting: includeContactRouting
            )
        }
        .onReceive(NotificationCenter.default.publisher(for: .assistantGenerateStealthPrivacyShield)) { note in
            if let body = note.userInfo?[AssistantActionKeys.bodyOnly] as? Bool {
                bodyOnly = body
            }
            generateStealthPrivacyShield()
        }
        .onReceive(NotificationCenter.default.publisher(for: .assistantGenerateLaunchMobilizationFootprint)) { note in
            if let body = note.userInfo?[AssistantActionKeys.bodyOnly] as? Bool {
                bodyOnly = body
            }
            generateLaunchMobilizationFootprint()
        }
        .onReceive(NotificationCenter.default.publisher(for: .assistantGenerateKeelportCascade)) { note in
            let focus = note.userInfo?[AssistantActionKeys.focus] as? String
            let includeAppStoreConnectChecklist = note.userInfo?[AssistantActionKeys.includeAppStoreConnectChecklist] as? Bool ?? true
            let includeAdultAndSubstanceSafety = note.userInfo?[AssistantActionKeys.includeAdultAndSubstanceSafety] as? Bool ?? true
            generateKeelportCascade(
                focus: focus ?? "AR Infusion membership, product cascade, media quality, and AI safety",
                includeAppStoreConnectChecklist: includeAppStoreConnectChecklist,
                includeAdultAndSubstanceSafety: includeAdultAndSubstanceSafety
            )
        }
        .onReceive(NotificationCenter.default.publisher(for: .assistantGenerateHiResHandoff)) { note in
            if let raw = note.userInfo?[AssistantActionKeys.mediaPlatform] as? String,
               let value = MediaTargetPlatform(rawValue: raw) {
                mediaPlatform = value
            }
            if let raw = note.userInfo?[AssistantActionKeys.mediaProfile] as? String,
               let value = MediaQualityProfile(rawValue: raw) {
                mediaProfile = value
            }
            if let raw = note.userInfo?[AssistantActionKeys.mediaQualityGoal] as? String,
               let value = MediaQualityGoal(rawValue: raw) {
                mediaQualityGoal = value
            }
            if let raw = note.userInfo?[AssistantActionKeys.mediaFormat] as? String,
               let value = MediaOutputFormat(rawValue: raw) {
                mediaOutputFormat = value
            }
            if let raw = note.userInfo?[AssistantActionKeys.mediaFilter] as? String,
               let value = MediaEnhancementFilter(rawValue: raw) {
                mediaFilter = value
            }
            if let value = note.userInfo?[AssistantActionKeys.faceTimeIntegration] as? Bool {
                faceTimeIntegration = value
            }
            if let value = note.userInfo?[AssistantActionKeys.videoChatIntegration] as? Bool {
                videoChatIntegration = value
            }
            if let value = note.userInfo?[AssistantActionKeys.mediaEarlyAccessOnly] as? Bool {
                mediaEarlyAccessOnly = value
            }
            createHiResEngineeringHandoff()
        }
        .onReceive(NotificationCenter.default.publisher(for: .assistantGenerateRealtimeCommunicationHandoff)) { note in
            if let channels = note.userInfo?[AssistantActionKeys.liveChannels] as? String {
                applyLiveChannels(from: channels)
            }
            if let raw = note.userInfo?[AssistantActionKeys.liveMinimumVideoProfile] as? String,
               let value = MediaQualityProfile(rawValue: raw) {
                liveMinimumVideoProfile = value
            }
            if let raw = note.userInfo?[AssistantActionKeys.liveLatencyTier] as? String,
               let value = LiveCommunicationLatencyTier(rawValue: raw) {
                liveLatencyTier = value
            }
            if let raw = note.userInfo?[AssistantActionKeys.mediaFilter] as? String,
               let value = MediaEnhancementFilter(rawValue: raw) {
                mediaFilter = value
            }
            if let value = note.userInfo?[AssistantActionKeys.liveRealtimeEnabled] as? Bool {
                liveRealtimeEnabled = value
            }
            if let value = note.userInfo?[AssistantActionKeys.liveOnDemandReplayEnabled] as? Bool {
                liveOnDemandReplayEnabled = value
            }
            if let value = note.userInfo?[AssistantActionKeys.liveMaximumParticipants] as? Int {
                liveMaximumParticipants = String(max(2, value))
            }
            createRealtimeCommunicationHandoff()
        }
        .onReceive(NotificationCenter.default.publisher(for: .assistantRunSystemCleanSweep)) { note in
            if let value = note.userInfo?[AssistantActionKeys.cleanupGeneratedFiles] as? Bool {
                cleanupGeneratedFiles = value
            }
            if let value = note.userInfo?[AssistantActionKeys.cleanupCachedEntitlements] as? Bool {
                cleanupCachedEntitlements = value
            }
            if let value = note.userInfo?[AssistantActionKeys.cleanupAssistantMessages] as? Bool {
                cleanupAssistantMessages = value
            }
            if let value = note.userInfo?[AssistantActionKeys.cleanupResetMediaState] as? Bool {
                cleanupResetMediaState = value
            }
            if let value = note.userInfo?[AssistantActionKeys.cleanupRecordReport] as? Bool {
                cleanupRecordReport = value
            }
            runSystemCleanSweep()
        }
        .onReceive(NotificationCenter.default.publisher(for: .assistantRunGlobalPilotLaunch)) { note in
            if let value = note.userInfo?[AssistantActionKeys.pilotFocus] as? String {
                pilotFocus = value
            }
            if let value = note.userInfo?[AssistantActionKeys.pilotCohortSize] as? Int {
                pilotCohortSize = String(max(25, value))
            }
            runGlobalPilotLaunch()
        }
        .onReceive(NotificationCenter.default.publisher(for: .assistantRunRoomScaleARRollout)) { note in
            if let value = note.userInfo?[AssistantActionKeys.roomName] as? String {
                roomName = value
            }
            if let value = note.userInfo?[AssistantActionKeys.wifiAlias] as? String {
                wifiAlias = value
            }
            if let value = note.userInfo?[AssistantActionKeys.privateJoinCapacity] as? Int {
                privateJoinCapacity = String(max(10, value))
            }
            if let value = note.userInfo?[AssistantActionKeys.pilotFocus] as? String {
                pilotFocus = value
            }
            runRoomScaleARRollout()
        }
    }

    private func generateAllDocs() {
        do {
            let urls = try TeamDocumentGenerator.generateAll(to: exportDirectory, bodyOnly: bodyOnly)
            statusMessage = "Generated: \n" + urls.map { $0.lastPathComponent }.joined(separator: "\n")
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        } catch {
            statusMessage = "Error: \(error.localizedDescription)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        }
    }

    private func createInvoice() {
        do {
            let h = Decimal(string: hours) ?? 0
            let r = Decimal(string: hourlyRate) ?? 0
            let url = try InvoiceGenerator.writeHourlyInvoice(
                to: exportDirectory,
                billToName: billToName,
                hours: h,
                hourlyRate: r,
                letterheadStyle: BrandPalette.founderPersonal
            )
            statusMessage = "Invoice created: \(url.lastPathComponent)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        } catch {
            statusMessage = "Error: \(error.localizedDescription)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        }
    }

    private func runInitiative(focus: String, includeContactRouting: Bool = false) {
        do {
            let url = try TeamDocumentGenerator.writeInitiativeLaunchShield(
                to: exportDirectory,
                focus: focus,
                includeContactRouting: includeContactRouting,
                bodyOnly: bodyOnly
            )
            statusMessage = "Initiative launch shield created: \(url.lastPathComponent)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        } catch {
            statusMessage = "Error: \(error.localizedDescription)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        }
    }

    private func generateKeelportCascade(
        focus: String = "AR Infusion membership, product cascade, media quality, and AI safety",
        includeAppStoreConnectChecklist: Bool = true,
        includeAdultAndSubstanceSafety: Bool = true
    ) {
        do {
            let url = try TeamDocumentGenerator.writeKeelportCascade(
                to: exportDirectory,
                focus: focus,
                includeAppStoreConnectChecklist: includeAppStoreConnectChecklist,
                includeAdultAndSubstanceSafety: includeAdultAndSubstanceSafety,
                bodyOnly: bodyOnly
            )
            statusMessage = "Keelport cascade created: \(url.lastPathComponent)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        } catch {
            statusMessage = "Error: \(error.localizedDescription)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        }
    }

    private func generateStealthPrivacyShield() {
        do {
            let url = try TeamDocumentGenerator.writeStealthPrivacyShield(
                to: exportDirectory,
                bodyOnly: bodyOnly
            )
            statusMessage = "Stealth privacy shield created: \(url.lastPathComponent)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        } catch {
            statusMessage = "Error: \(error.localizedDescription)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        }
    }

    private func generateLaunchMobilizationFootprint() {
        do {
            let url = try TeamDocumentGenerator.writeLaunchMobilizationFootprint(
                to: exportDirectory,
                bodyOnly: bodyOnly
            )
            statusMessage = "Launch mobilization footprint created: \(url.lastPathComponent)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        } catch {
            statusMessage = "Error: \(error.localizedDescription)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        }
    }

    private func generateLegalHandoff(
        focus: String = "ChatGPT, Faraj Law, Faraj Legal, eSign, and A-Z lifetime work handoff"
    ) {
        do {
            let url = try TeamDocumentGenerator.writeLegalHandoff(
                to: exportDirectory,
                focus: focus,
                bodyOnly: bodyOnly
            )
            statusMessage = "Legal eSign handoff created: \(url.lastPathComponent)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        } catch {
            statusMessage = "Error: \(error.localizedDescription)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        }
    }

    private func createHiResEngineeringHandoff() {
        do {
            let request = mediaRequest()
            let url = try TeamDocumentGenerator.writeHiResMediaEngineeringHandoff(
                to: exportDirectory,
                request: request
            )
            statusMessage = "Hi-res engineering handoff created: \(url.lastPathComponent)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        } catch {
            statusMessage = "Error: \(error.localizedDescription)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        }
    }

    private func createRealtimeCommunicationHandoff() {
        do {
            let request = liveCommunicationRequest()
            let url = try TeamDocumentGenerator.writeRealtimeCommunicationHandoff(
                to: exportDirectory,
                request: request
            )
            statusMessage = "Realtime communication handoff created: \(url.lastPathComponent)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        } catch {
            statusMessage = "Error: \(error.localizedDescription)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        }
    }

    private func liveCommunicationRequest() -> LiveCommunicationRequest {
        let parsedParticipants = Int(liveMaximumParticipants.trimmingCharacters(in: .whitespacesAndNewlines)) ?? 500
        return LiveCommunicationRequest(
            channels: selectedLiveChannels(),
            minimumVideoProfile: liveMinimumVideoProfile,
            enhancementFilter: mediaFilter,
            latencyTier: liveLatencyTier,
            supportsRealtime: liveRealtimeEnabled,
            supportsOnDemandReplay: liveOnDemandReplayEnabled,
            maximumParticipants: max(2, parsedParticipants)
        )
    }

    private func selectedLiveChannels() -> [LiveCommunicationChannel] {
        var channels: [LiveCommunicationChannel] = []
        if liveVideoEnabled { channels.append(.liveVideo) }
        if liveTextEnabled { channels.append(.realTimeText) }
        if liveVoiceEnabled { channels.append(.onDemandVoice) }
        return channels.isEmpty ? LiveCommunicationChannel.allCases : channels
    }

    private func applyLiveChannels(from rawValue: String) {
        let tokens = rawValue
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() }

        if tokens.isEmpty {
            liveVideoEnabled = true
            liveTextEnabled = true
            liveVoiceEnabled = true
            return
        }

        let normalized = Set(tokens)
        liveVideoEnabled = normalized.contains { $0.contains("video") }
        liveTextEnabled = normalized.contains { $0.contains("text") || $0.contains("chat") }
        liveVoiceEnabled = normalized.contains { $0.contains("voice") || $0.contains("audio") }
    }

    private func runRoomScaleARRollout() {
        do {
            let capacity = max(10, Int(privateJoinCapacity.trimmingCharacters(in: .whitespacesAndNewlines)) ?? 50)
            privateJoinCapacity = String(capacity)

            let urls = try TeamDocumentGenerator.writeRoomScaleARRolloutBundle(
                to: exportDirectory,
                roomName: roomName,
                wifiAlias: wifiAlias,
                focus: pilotFocus,
                privateCapacity: capacity,
                bodyOnly: bodyOnly
            )

            let names = urls.map { $0.lastPathComponent }
            statusMessage = "Room-scale AR rollout package ready.\n" + names.joined(separator: "\n")
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        } catch {
            statusMessage = "Error: \(error.localizedDescription)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        }
    }

    private func runGlobalPilotLaunch() {
        do {
            let cohortSize = max(25, Int(pilotCohortSize.trimmingCharacters(in: .whitespacesAndNewlines)) ?? 150)
            pilotCohortSize = String(cohortSize)

            let hiResURL = try TeamDocumentGenerator.writeHiResMediaEngineeringHandoff(
                to: exportDirectory,
                request: mediaRequest()
            )
            let realtimeURL = try TeamDocumentGenerator.writeRealtimeCommunicationHandoff(
                to: exportDirectory,
                request: liveCommunicationRequest()
            )
            let productLineURL = try TeamDocumentGenerator.writeGlobalProductLineComingSoon(
                to: exportDirectory,
                focus: pilotFocus,
                cohortSize: cohortSize,
                bodyOnly: bodyOnly
            )
            let pilotRunbookURL = try TeamDocumentGenerator.writePilotInteractionRunbook(
                to: exportDirectory,
                focus: pilotFocus,
                cohortSize: cohortSize,
                bodyOnly: bodyOnly
            )
            let roomCapacity = max(10, Int(privateJoinCapacity.trimmingCharacters(in: .whitespacesAndNewlines)) ?? 50)
            privateJoinCapacity = String(roomCapacity)
            let roomRolloutURLs = try TeamDocumentGenerator.writeRoomScaleARRolloutBundle(
                to: exportDirectory,
                roomName: roomName,
                wifiAlias: wifiAlias,
                focus: pilotFocus,
                privateCapacity: roomCapacity,
                bodyOnly: bodyOnly
            )

            let generatedFiles = [
                hiResURL.lastPathComponent,
                realtimeURL.lastPathComponent,
                productLineURL.lastPathComponent,
                pilotRunbookURL.lastPathComponent
            ] + roomRolloutURLs.map(\.lastPathComponent)

            statusMessage = "Pilot launch package ready (COMING SOON).\n" + generatedFiles.joined(separator: "\n")
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        } catch {
            statusMessage = "Error: \(error.localizedDescription)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        }
    }

    private func runSystemCleanSweep() {
        var actions: [String] = []
        var manualFollowUps: [String] = []

        do {
            if cleanupGeneratedFiles {
                let candidates = try FileManager.default.contentsOfDirectory(
                    at: exportDirectory,
                    includingPropertiesForKeys: nil,
                    options: [.skipsHiddenFiles]
                )
                let removable = candidates.filter { url in
                    let ext = url.pathExtension.lowercased()
                    return ext == "md" || ext == "txt"
                }
                for url in removable {
                    try FileManager.default.removeItem(at: url)
                    actions.append("Removed \(url.lastPathComponent).")
                }
                if removable.isEmpty {
                    actions.append("No generated markdown or text files were found in the export directory.")
                }
            }

            if cleanupCachedEntitlements {
                UserDefaults.standard.removeObject(forKey: "grantedProducts")
                grantedProducts = []
                actions.append("Cleared cached entitlements.")
            }

            if cleanupResetMediaState {
                resetMediaAndCommunicationDefaults()
                actions.append("Reset media and communication controls to defaults.")
            }

            if cleanupAssistantMessages {
                manualFollowUps.append("Assistant messages are in-memory per open view. Close and reopen the assistant sheet to clear the visible transcript.")
            }

            if cleanupRecordReport {
                let reportURL = try writeCleanSweepReport(actions: actions, manualFollowUps: manualFollowUps)
                actions.append("Wrote cleanup report: \(reportURL.lastPathComponent).")
            }

            let summary = (actions + manualFollowUps.map { "Manual follow-up: \($0)" }).joined(separator: "\n")
            statusMessage = "System clean sweep completed.\n\(summary)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        } catch {
            statusMessage = "Error: \(error.localizedDescription)"
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        }
    }

    private func writeCleanSweepReport(actions: [String], manualFollowUps: [String]) throws -> URL {
        let timestamp = ISO8601DateFormatter().string(from: Date())
        var lines: [String] = [
            "# System Clean Sweep Report",
            "",
            "Generated: \(timestamp)",
            "",
            "## Local Cleanup Actions"
        ]

        if actions.isEmpty {
            lines.append("- No automatic actions were selected.")
        } else {
            lines.append(contentsOf: actions.map { "- \($0)" })
        }

        lines.append("")
        lines.append("## Manual Follow-Ups")
        if manualFollowUps.isEmpty {
            lines.append("- No manual follow-up required.")
        } else {
            lines.append(contentsOf: manualFollowUps.map { "- \($0)" })
        }

        lines.append("")
        lines.append("## Scope Notice")
        lines.append("- This clean sweep only applies to local app-generated artifacts, local cache state, and local UI defaults.")
        lines.append("- External websites, backend services, hardware firmware, and third-party accounts require provider-side controls.")

        let url = exportDirectory.appendingPathComponent("System_Clean_Sweep_Report.md")
        try Data(lines.joined(separator: "\n").utf8).write(to: url)
        return url
    }

    private func resetMediaAndCommunicationDefaults() {
        mediaPlatform = .iOS
        mediaProfile = .ultraHD20K
        mediaQualityGoal = .qualityFirst
        mediaOutputFormat = .heif
        mediaFilter = .remarkable
        faceTimeIntegration = true
        videoChatIntegration = true
        mediaEarlyAccessOnly = true
        mediaJobProgress = 0
        mediaJobID = nil
        liveVideoEnabled = true
        liveTextEnabled = true
        liveVoiceEnabled = true
        liveMinimumVideoProfile = .ultraHD20K
        liveLatencyTier = .low
        liveRealtimeEnabled = true
        liveOnDemandReplayEnabled = true
        liveMaximumParticipants = "500"
        pilotFocus = "On-demand live interaction across hardware, software, apps, and services"
        pilotCohortSize = "150"
        roomName = "Main Experience Room"
        wifiAlias = "Primary Wi-Fi"
        privateJoinCapacity = "50"
    }

    private func queueHiResBackgroundProcessing() async {
        let request = mediaRequest()
        let jobID = await HiResMediaPipeline.shared.submit(request: request)
        await MainActor.run {
            mediaJobID = jobID
            mediaJobProgress = 0
            statusMessage = "Queued hi-res media background processing."
            NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
        }

        while true {
            guard let snapshot = await HiResMediaPipeline.shared.snapshot(for: jobID) else { break }
            await MainActor.run {
                mediaJobProgress = snapshot.progress
                statusMessage = "Hi-res job \(snapshot.status.rawValue): \(snapshot.message)"
                NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
            }
            if snapshot.status == .completed || snapshot.status == .failed {
                break
            }
            try? await Task.sleep(nanoseconds: 200_000_000)
        }
    }

    private func mediaRequest() -> MediaRenderRequest {
        MediaRenderRequest(
            platform: mediaPlatform,
            requestedProfile: mediaProfile,
            qualityGoal: mediaQualityGoal,
            outputFormat: mediaOutputFormat,
            enhancementFilter: mediaFilter,
            modules: [.teamExport, .assistant],
            featureFlags: MediaFeatureFlags(
                enableHiResRendering: true,
                enableFaceTimeIntegration: faceTimeIntegration,
                enableVideoChatIntegration: videoChatIntegration,
                earlyAccessOnly: mediaEarlyAccessOnly
            )
        )
    }

    private func restoreAndVerify() async {
        await MainActor.run {
            statusMessage = "Restoring..."
        }
        do {
            let result = try await StorefrontVerifier.shared.restoreAndVerify()
            await MainActor.run {
                statusMessage = result
                NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
            }
            await refreshGrantedFromBackend()
        } catch {
            await MainActor.run {
                statusMessage = "Error: \(error.localizedDescription)"
                NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
            }
        }
    }

    private func refreshGrantedFromBackend() async {
        let grantedURL = StorefrontVerifier.backendVerifyURL.appendingPathComponent("granted")
        do {
            let (data, _) = try await URLSession.shared.data(from: grantedURL)
            let granted = try JSONDecoder().decode([String].self, from: data)
            await cacheEntitlements(granted)
            await MainActor.run {
                grantedProducts = granted
                NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: "Entitlements refreshed: \(granted.count)"])
            }
        } catch {
            await MainActor.run {
                statusMessage += "\nFailed to refresh entitlements: \(error.localizedDescription)"
                NotificationCenter.default.post(name: .assistantActionStatus, object: nil, userInfo: [AssistantStatusKeys.message: statusMessage])
            }
        }
    }

    private func manageSubscriptions() {
        Task {
            await MainActor.run {
                statusMessage = "Opening subscriptions..."
            }
            await StorefrontVerifier.shared.manageSubscriptions()
        }
    }

    private func loadCachedEntitlements() async {
        await MainActor.run {
            if let cached = UserDefaults.standard.array(forKey: "grantedProducts") as? [String] {
                grantedProducts = cached
            }
        }
    }

    private func cacheEntitlements(_ list: [String]) async {
        UserDefaults.standard.set(list, forKey: "grantedProducts")
    }
}

#Preview {
    TeamExportView()
}

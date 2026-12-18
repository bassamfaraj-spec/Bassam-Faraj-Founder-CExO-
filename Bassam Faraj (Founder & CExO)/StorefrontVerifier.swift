import Foundation
import StoreKit
#if canImport(UIKit)
import UIKit
#endif
#if canImport(AppKit)
import AppKit
#endif

public final class StorefrontVerifier {
    public static let shared = StorefrontVerifier()
    // TODO: Replace with your backend verify URL
    public static let backendVerifyURL = URL(string: "https://bassamfaraj.com/verify/storekit")!

    public func restoreAndVerify() async throws -> String {
        // sync() refreshes the device's transactions; it returns nothing.
        try await AppStore.sync()
        var entitlementsForVerification: [[String: String]] = []

        for await entitlement in Transaction.currentEntitlements {
            let transaction = try checkVerified(entitlement)
            entitlementsForVerification.append([
                "productId": transaction.productID,
                "transactionId": String(transaction.id)
            ])
        }

        var request = URLRequest(url: Self.backendVerifyURL)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let requestBody = ["entitlements": entitlementsForVerification]
        request.httpBody = try JSONSerialization.data(withJSONObject: requestBody, options: [])

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw NSError(domain: "StorefrontVerifier",
                          code: 1,
                          userInfo: [NSLocalizedDescriptionKey : "Network error or invalid response"])
        }

        let json = try JSONSerialization.jsonObject(with: data, options: [])
        guard let dict = json as? [String: Any],
              let status = dict["status"] as? String else {
            throw NSError(domain: "StorefrontVerifier",
                          code: 2,
                          userInfo: [NSLocalizedDescriptionKey : "Malformed response"])
        }

        if status != "ok" {
            let message = dict["message"] as? String ?? "Unknown error"
            throw NSError(domain: "StorefrontVerifier",
                          code: 3,
                          userInfo: [NSLocalizedDescriptionKey : message])
        }

        let granted = dict["granted"] as? [String] ?? []

        return "Verified \(entitlementsForVerification.count) entitlements (\(granted.count) granted)"
    }

    private func checkVerified<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case .verified(let safe):
            return safe
        case .unverified:
            throw NSError(domain: "StorefrontVerifier",
                          code: 0,
                          userInfo: [NSLocalizedDescriptionKey: "Transaction unverified"])
        }
    }

    @MainActor
    public func manageSubscriptions() async {
        #if os(iOS)
        // StoreKit's sheet needs the window scene to present in.
        if let scene = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .first(where: { $0.activationState == .foregroundActive })
        {
            do {
                try await AppStore.showManageSubscriptions(in: scene)
                return
            } catch {
                // Fall through to the App Store subscriptions page.
            }
        }
        #endif
        guard let url = URL(string: "https://apps.apple.com/account/subscriptions") else { return }
        #if canImport(UIKit)
        await UIApplication.shared.open(url)
        #elseif canImport(AppKit)
        NSWorkspace.shared.open(url)
        #endif
    }
}

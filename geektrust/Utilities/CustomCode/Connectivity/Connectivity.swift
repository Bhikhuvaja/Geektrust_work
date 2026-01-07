//
import Reachability
import Foundation
import UIKit

class Connectivity {

    static let shared: Connectivity = Connectivity()

    private var currentConnected: Bool = true

    public var isConnected: Bool {
        return currentConnected
    }

    private init() {

    }

    public func manageInternetConnectionState() {

        self.currentConnected = !(reachability.connection == .unavailable)

        // Start the notifier for the internet connections.
        do {
            try reachability.startNotifier()
        } catch {
            print("Unable to start notifier")
        }

        reachability.whenUnreachable = { _ in
            // Internet is NOT connected.
            print("Not reachable")
            self.currentConnected = false
            AlertMesage.showInternetNotConnected(message: Localizable.info.noInternetConnetedTitle)
        }

        reachability.whenReachable = { _ in
            // Internet is connected.
            print("Internet Connected")
            self.currentConnected = true
        }

    }
}

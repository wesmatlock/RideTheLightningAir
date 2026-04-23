import ActivityKit
import Foundation
import Observation

@Observable
final class LiveActivityManager {
    private var activity: Activity<FlightAttributes>?

    var isActive: Bool { activity != nil }

    var statusLabel: String {
        guard let activity else { return "No active activity" }
        return "Active — \(activity.content.state.status.displayLabel)"
    }

    func start() {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else {
            print("Live Activities not enabled on this device")
            return
        }

        let attributes = FlightAttributes(
            flightNumber: "RTL 1984",
            origin: "SFO",
            destination: "JFK",
            gate: "M72"
        )

        let departure = Date.now.addingTimeInterval(2 * 3600)

        let initialState = FlightAttributes.ContentState(
            status: .boarding,
            departureTime: departure,
            estimatedArrival: departure.addingTimeInterval(5.5 * 3600)
        )

        do {
            activity = try Activity.request(
                attributes: attributes,
                content: .init(state: initialState, staleDate: nil)
            )
        } catch {
            print("Failed to start Live Activity: \(error)")
        }
    }

    func update(status: FlightLiveStatus) async {
        guard let activity else { return }

        let updatedState = FlightAttributes.ContentState(
            status: status,
            departureTime: activity.content.state.departureTime,
            estimatedArrival: activity.content.state.estimatedArrival
        )

        await activity.update(.init(state: updatedState, staleDate: nil))
    }

    func end() async {
        guard let activity else { return }

        let finalState = FlightAttributes.ContentState(
            status: .landed,
            departureTime: activity.content.state.departureTime,
            estimatedArrival: activity.content.state.estimatedArrival
        )

        await activity.end(
            .init(state: finalState, staleDate: nil),
            dismissalPolicy: .after(Date.now.addingTimeInterval(30))
        )

        self.activity = nil
    }
}

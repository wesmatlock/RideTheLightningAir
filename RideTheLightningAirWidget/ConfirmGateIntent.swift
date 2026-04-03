import AppIntents
import WidgetKit

struct ConfirmGateIntent: AppIntent {
    static var title: LocalizedStringResource = "Confirm Gate"

    func perform() async throws -> some IntentResult {
        FlightStore.shared.status = .gateConfirmed
        return .result()
    }
}

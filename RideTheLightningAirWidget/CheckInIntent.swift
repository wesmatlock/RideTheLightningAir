import AppIntents
import WidgetKit

struct CheckInIntent: AppIntent {
    static var title: LocalizedStringResource = "Check In"

    func perform() async throws -> some IntentResult {
        FlightStore.shared.status = .checkedIn
        return .result()
    }
}

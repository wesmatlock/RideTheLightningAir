import ActivityKit
import WidgetKit
import SwiftUI

struct RTLAirLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: FlightAttributes.self) { context in
            LockScreenLiveActivityView(context: context)
                .activityBackgroundTint(.black)
                .activitySystemActionForegroundColor(.rtlYellow)

        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Label(context.attributes.origin, systemImage: "airplane.departure")
                        .font(.caption).bold()
                        .padding(.leading, 14)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Label(context.attributes.destination, systemImage: "airplane.arrival")
                        .font(.caption).bold()
                        .padding(.trailing, 14)
                }
                DynamicIslandExpandedRegion(.center) {
                    Text(context.attributes.flightNumber)
                        .font(.headline).bold()
                }
                DynamicIslandExpandedRegion(.bottom) {
                    HStack {
                        Text(context.state.status.displayLabel)
                        Spacer()
                        Text("ETA: \(context.state.estimatedArrival, style: .time)")
                    }
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 14)
                }
            } compactLeading: {
                Label(context.attributes.flightNumber, systemImage: "bolt.fill")
                    .font(.caption2).bold()
            } compactTrailing: {
                Text(context.state.estimatedArrival, style: .time)
                    .font(.caption2)
            } minimal: {
                Image(systemName: "airplane")
                    .foregroundStyle(.rtlYellow)
            }
        }
    }
}

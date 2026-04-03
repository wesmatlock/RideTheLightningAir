import SwiftUI
import WidgetKit

private let yellow = Color(red: 1.0, green: 0.85, blue: 0.0)

struct MediumWidgetView: View {
    let entry: FlightEntry

    var body: some View {
        switch entry.status {
        case .notCheckedIn:
            NotCheckedInView(flight: entry.flight)
        case .checkedIn:
            CheckedInView(flight: entry.flight)
        case .gateConfirmed:
            GateConfirmedView(flight: entry.flight)
        }
    }
}

// MARK: - Set 1: Not Checked In

private struct NotCheckedInView: View {
    let flight: Flight

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 4) {
                    Text("⚡️")
                    Text(flight.flightNumber)
                        .font(.headline).bold()
                        .foregroundStyle(yellow)
                }
                Text("\(flight.origin) → \(flight.destination)")
                    .font(.subheadline)
                    .foregroundStyle(.white)
                Text(flight.departureTime, style: .time)
                    .font(.caption)
                    .foregroundStyle(.gray)
                Text("Gate \(flight.gate)")
                    .font(.caption)
                    .foregroundStyle(.gray)
            }
            Spacer()
            Button(intent: CheckInIntent()) {
                HStack(spacing: 4) {
                    Image(systemName: "bolt.fill")
                    Text("Check In")
                }
                .font(.caption).bold()
                .foregroundStyle(.black)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(yellow)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            .buttonStyle(.plain)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .background(Color.black)
    }
}

// MARK: - Set 2: Checked In

private struct CheckedInView: View {
    let flight: Flight

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 4) {
                    Text("⚡️")
                    Text(flight.flightNumber)
                        .font(.headline).bold()
                        .foregroundStyle(yellow)
                    Text("✓")
                        .font(.caption).bold()
                        .foregroundStyle(.green)
                }
                Text("\(flight.origin) → \(flight.destination)")
                    .font(.subheadline)
                    .foregroundStyle(.white)
                Text(flight.departureTime, style: .time)
                    .font(.caption)
                    .foregroundStyle(.gray)
                Text("Checked in — head to Gate \(flight.gate)")
                    .font(.caption)
                    .foregroundStyle(.gray)
            }
            Spacer()
            Button(intent: ConfirmGateIntent()) {
                HStack(spacing: 4) {
                    Image(systemName: "bolt.fill")
                    Text("Gate \(flight.gate)")
                }
                .font(.caption).bold()
                .foregroundStyle(.black)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(yellow)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            .buttonStyle(.plain)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .background(Color.black)
    }
}

// MARK: - Set 3: Gate Confirmed

private struct GateConfirmedView: View {
    let flight: Flight

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Cleared for Takeoff ⚡️")
                .font(.headline).bold()
                .foregroundStyle(yellow)
            Text("\(flight.flightNumber)  ·  \(flight.origin) → \(flight.destination)")
                .font(.subheadline)
                .foregroundStyle(.white)
            HStack(spacing: 4) {
                Text(flight.departureTime, style: .time)
                Text("·  Gate \(flight.gate)")
            }
            .font(.caption)
            .foregroundStyle(.gray)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .padding()
        .background(Color.black)
    }
}

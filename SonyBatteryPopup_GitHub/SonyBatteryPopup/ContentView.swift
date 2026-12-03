import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var audioRoute: AudioRouteMonitor

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.04, blue: 0.055).ignoresSafeArea()

            VStack(spacing: 28) {
                HStack {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("SONY")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .tracking(3)
                            .foregroundStyle(.white.opacity(0.55))
                        Text("Battery Popup")
                            .font(.system(size: 29, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                    }
                    Spacer()
                    Image(systemName: "waveform")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.8))
                        .frame(width: 52, height: 52)
                        .background(.white.opacity(0.09), in: Circle())
                }

                VStack(spacing: 18) {
                    HStack(spacing: 12) {
                        Image(systemName: "headphones")
                            .font(.system(size: 25, weight: .medium))
                            .frame(width: 54, height: 54)
                            .background(.white.opacity(0.09), in: RoundedRectangle(cornerRadius: 16))
                        VStack(alignment: .leading, spacing: 4) {
                            Text(audioRoute.isConnected ? "Připojeno" : "Nepřipojeno")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(.white)
                            Text(audioRoute.outputName)
                                .font(.system(size: 13))
                                .foregroundStyle(.white.opacity(0.55))
                                .lineLimit(1)
                        }
                        Spacer()
                        Circle()
                            .fill(audioRoute.isConnected ? Color.green : Color.gray)
                            .frame(width: 9, height: 9)
                    }

                    Divider().overlay(.white.opacity(0.12))

                    BatteryRow(title: "Levé sluchátko", symbol: "L", detail: "Úroveň baterie není dostupná")
                    BatteryRow(title: "Pravé sluchátko", symbol: "R", detail: "Úroveň baterie není dostupná")
                    BatteryRow(title: "Nabíjecí pouzdro", symbol: "case", detail: "Úroveň baterie není dostupná")
                }
                .padding(20)
                .background(
                    LinearGradient(
                        colors: [Color(red: 0.15, green: 0.16, blue: 0.19),
                                 Color(red: 0.09, green: 0.10, blue: 0.13)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    in: RoundedRectangle(cornerRadius: 28, style: .continuous)
                )
                .overlay {
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .stroke(.white.opacity(0.09), lineWidth: 1)
                }

                Text("WF-1000XM3")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(.white.opacity(0.4))

                Button {
                    audioRoute.refreshRoute()
                } label: {
                    Label("Obnovit připojení", systemImage: "arrow.clockwise")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(.white.opacity(0.11), in: Capsule())
                }

                Spacer(minLength: 0)
                Text("Prototyp rozhraní • údaje o baterii zatím nejsou propojené")
                    .font(.system(size: 11))
                    .foregroundStyle(.white.opacity(0.35))
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, 22)
            .padding(.top, 30)
            .padding(.bottom, 18)
        }
    }
}

private struct BatteryRow: View {
    let title: String
    let symbol: String
    let detail: String

    var body: some View {
        HStack(spacing: 13) {
            ZStack {
                RoundedRectangle(cornerRadius: 11)
                    .fill(.white.opacity(0.08))
                    .frame(width: 42, height: 42)
                if symbol == "case" {
                    Image(systemName: "battery.100")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundStyle(.white.opacity(0.85))
                } else {
                    Text(symbol)
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.85))
                }
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                Text(detail)
                    .font(.system(size: 11))
                    .foregroundStyle(.white.opacity(0.45))
            }
            Spacer()
            Text("—")
                .font(.system(size: 18, weight: .semibold, design: .rounded))
                .foregroundStyle(.white.opacity(0.55))
        }
    }
}

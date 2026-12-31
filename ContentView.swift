// Swift, ContentView.swift, TIFFANY PREMIUM iOS app
import SwiftUI

@main
struct TiffanyPremiumApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
        }
    }
}

struct ContentView: View {
    @State private var selectedTab = "Combat"
    @State private var enabled: [String: Bool] = [
        "Aim settings": false,
        "Precision control": false,
        "Recoil settings": false,
        "Player information": false,
        "Overlay display": false
    ]

    private let tabs = ["Combat", "Visual", "Settings"]

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.035, green: 0.045, blue: 0.085),
                         Color(red: 0.10, green: 0.12, blue: 0.20),
                         Color(red: 0.035, green: 0.045, blue: 0.085)],
                startPoint: .topLeading, endPoint: .bottomTrailing
            ).ignoresSafeArea()

            Circle()
                .fill(Color.cyan.opacity(0.13))
                .frame(width: 260, height: 260)
                .blur(radius: 70)
                .offset(x: 130, y: -300)

            VStack(spacing: 20) {
                header

                HStack(spacing: 8) {
                    ForEach(tabs, id: \.self) { tab in
                        Button {
                            selectedTab = tab
                        } label: {
                            Text(tab.uppercased())
                                .font(.system(size: 11, weight: .bold, design: .rounded))
                                .tracking(1.1)
                                .foregroundStyle(selectedTab == tab ? .white : .white.opacity(0.48))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 13)
                                .background {
                                    if selectedTab == tab {
                                        RoundedRectangle(cornerRadius: 13)
                                            .fill(.white.opacity(0.13))
                                            .overlay(RoundedRectangle(cornerRadius: 13)
                                                .stroke(.white.opacity(0.18), lineWidth: 1))
                                    }
                                }
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(6)
                .glassPanel()

                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(selectedTab)
                                .font(.system(size: 22, weight: .bold, design: .rounded))
                            Text(sectionSubtitle)
                                .font(.system(size: 11, weight: .medium))
                                .foregroundStyle(.white.opacity(0.45))
                        }
                        Spacer()
                        Image(systemName: selectedTab == "Combat" ? "scope" :
                                selectedTab == "Visual" ? "eye" : "slider.horizontal.3")
                            .font(.system(size: 19, weight: .semibold))
                            .foregroundStyle(Color.cyan.opacity(0.9))
                            .frame(width: 42, height: 42)
                            .background(.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 13))
                    }

                    ForEach(itemsForTab, id: \.self) { item in
                        ToggleRow(title: item, isOn: binding(for: item))
                    }
                }
                .padding(18)
                .glassPanel()

                HStack(spacing: 8) {
                    Circle().fill(Color.green).frame(width: 6, height: 6)
                    Text("TIFFANY PREMIUM")
                    Spacer()
                    Text("UI BUILD 1.0")
                }
                .font(.system(size: 9, weight: .bold, design: .rounded))
                .tracking(1)
                .foregroundStyle(.white.opacity(0.38))
                .padding(.horizontal, 4)

                Spacer(minLength: 0)
            }
            .padding(.horizontal, 20)
            .padding(.top, 18)
            .padding(.bottom, 12)
        }
    }

    private var header: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 15)
                    .fill(LinearGradient(colors: [.cyan.opacity(0.8), .blue.opacity(0.45)],
                                         startPoint: .topLeading, endPoint: .bottomTrailing))
                Image(systemName: "diamond.fill")
                    .font(.system(size: 19, weight: .bold))
                    .foregroundStyle(.white)
            }
            .frame(width: 48, height: 48)

            VStack(alignment: .leading, spacing: 3) {
                Text("TIFFANY")
                    .font(.system(size: 20, weight: .black, design: .rounded))
                    .tracking(2.2)
                Text("PREMIUM CONTROL PANEL")
                    .font(.system(size: 9, weight: .semibold))
                    .tracking(1.25)
                    .foregroundStyle(.white.opacity(0.43))
            }
            Spacer()
            Image(systemName: "sparkles")
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(.cyan.opacity(0.85))
        }
    }

    private var sectionSubtitle: String {
        switch selectedTab {
        case "Combat": return "CONTROL MODULES"
        case "Visual": return "DISPLAY PREFERENCES"
        default: return "APPLICATION OPTIONS"
        }
    }

    private var itemsForTab: [String] {
        switch selectedTab {
        case "Combat": return ["Aim settings", "Precision control", "Recoil settings"]
        case "Visual": return ["Player information", "Overlay display"]
        default: return ["Haptic feedback", "Compact interface"]
        }
    }

    private func binding(for key: String) -> Binding<Bool> {
        Binding(
            get: { enabled[key] ?? false },
            set: { enabled[key] = $0 }
        )
    }
}

struct ToggleRow: View {
    let title: String
    @Binding var isOn: Bool

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                Text(isOn ? "ENABLED" : "DISABLED")
                    .font(.system(size: 9, weight: .bold))
                    .tracking(1)
                    .foregroundStyle(isOn ? .cyan : .white.opacity(0.32))
            }
            Spacer()
            Toggle(title, isOn: $isOn)
                .labelsHidden()
                .tint(.cyan)
        }
        .padding(.vertical, 7)
    }
}

extension View {
    func glassPanel() -> some View {
        self
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 22))
            .overlay {
                RoundedRectangle(cornerRadius: 22)
                    .stroke(.white.opacity(0.12), lineWidth: 1)
            }
            .shadow(color: .black.opacity(0.22), radius: 22, y: 10)
    }
}

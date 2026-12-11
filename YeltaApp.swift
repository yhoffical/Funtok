import SwiftUI

@main
struct YeltaApp: App {
    var body: some Scene {
        WindowGroup {
            YeltaHomeView()
                .preferredColorScheme(.dark)
        }
    }
}

struct YeltaHomeView: View {
    private let robloxAppURL = URL(string: "roblox://")!
    private let robloxWebsiteURL = URL(string: "https://www.roblox.com/home")!
    private let discoverURL = URL(string: "https://www.roblox.com/discover")!
    private let avatarURL = URL(string: "https://www.roblox.com/my/avatar")!

    @State private var showSettings = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.035, green: 0.045, blue: 0.075),
                         Color(red: 0.10, green: 0.055, blue: 0.19)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    header

                    VStack(alignment: .leading, spacing: 10) {
                        Text("YOUR ROBLOX,")
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .tracking(2.2)
                            .foregroundStyle(.white.opacity(0.55))
                        Text("One tap away.")
                            .font(.system(size: 34, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                        Text("Launch Roblox and jump back into your favorite experiences.")
                            .font(.system(size: 15))
                            .foregroundStyle(.white.opacity(0.65))
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    Button(action: openRoblox) {
                        HStack(spacing: 14) {
                            Image(systemName: "play.fill")
                                .font(.system(size: 19, weight: .bold))
                            VStack(alignment: .leading, spacing: 3) {
                                Text("Open Roblox")
                                    .font(.system(size: 18, weight: .bold, design: .rounded))
                                Text("Launch the official Roblox app")
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundStyle(.white.opacity(0.72))
                            }
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.system(size: 15, weight: .bold))
                        }
                        .foregroundStyle(.white)
                        .padding(18)
                        .frame(maxWidth: .infinity)
                        .background(
                            LinearGradient(colors: [Color(red: 0.42, green: 0.25, blue: 0.95),
                                                    Color(red: 0.25, green: 0.38, blue: 0.95)],
                                           startPoint: .leading, endPoint: .trailing)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                    }
                    .buttonStyle(.plain)

                    VStack(alignment: .leading, spacing: 13) {
                        Text("QUICK ACCESS")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .tracking(1.8)
                            .foregroundStyle(.white.opacity(0.55))

                        HStack(spacing: 12) {
                            QuickTile(title: "Discover", subtitle: "Find experiences", icon: "safari.fill") {
                                open(discoverURL)
                            }
                            QuickTile(title: "Avatar", subtitle: "Customize yours", icon: "person.crop.square") {
                                open(avatarURL)
                            }
                        }
                        HStack(spacing: 12) {
                            QuickTile(title: "Roblox Home", subtitle: "Official website", icon: "house.fill") {
                                open(robloxWebsiteURL)
                            }
                            QuickTile(title: "Settings", subtitle: "About Yelta", icon: "gearshape.fill") {
                                showSettings = true
                            }
                        }
                    }

                    HStack(spacing: 10) {
                        Image(systemName: "info.circle.fill")
                            .foregroundStyle(Color(red: 0.62, green: 0.55, blue: 1))
                        Text("Yelta is a companion launcher. Roblox sign-in, gameplay and account features stay in the official Roblox app or website.")
                            .font(.system(size: 12))
                            .foregroundStyle(.white.opacity(0.58))
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(14)
                    .background(.white.opacity(0.055))
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
                .padding(20)
                .padding(.top, 12)
                .frame(maxWidth: 680)
                .frame(maxWidth: .infinity)
            }
        }
        .sheet(isPresented: $showSettings) {
            SettingsSheet()
                .presentationDetents([.medium])
        }
    }

    private var header: some View {
        HStack(spacing: 10) {
            ZStack {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(Color.white.opacity(0.10))
                    .frame(width: 42, height: 42)
                Text("Y")
                    .font(.system(size: 25, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
            }
            VStack(alignment: .leading, spacing: 1) {
                Text("YELTA")
                    .font(.system(size: 17, weight: .black, design: .rounded))
                    .tracking(2)
                    .foregroundStyle(.white)
                Text("ROBLOX COMPANION")
                    .font(.system(size: 9, weight: .bold))
                    .tracking(1.3)
                    .foregroundStyle(.white.opacity(0.48))
            }
            Spacer()
            Text("BETA")
                .font(.system(size: 10, weight: .bold))
                .tracking(1)
                .foregroundStyle(Color(red: 0.76, green: 0.70, blue: 1))
                .padding(.horizontal, 11)
                .padding(.vertical, 7)
                .background(Color.purple.opacity(0.18))
                .clipShape(Capsule())
        }
    }

    private func openRoblox() {
        UIApplication.shared.open(robloxAppURL, options: [:]) { success in
            if !success {
                UIApplication.shared.open(robloxWebsiteURL)
            }
        }
    }

    private func open(_ url: URL) {
        UIApplication.shared.open(url)
    }
}

struct QuickTile: View {
    let title: String
    let subtitle: String
    let icon: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 13) {
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(Color(red: 0.72, green: 0.66, blue: 1))
                    .frame(width: 40, height: 40)
                    .background(Color.purple.opacity(0.17))
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                    Text(subtitle)
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(.white.opacity(0.52))
                }
            }
            .frame(maxWidth: .infinity, minHeight: 112, alignment: .leading)
            .padding(15)
            .background(.white.opacity(0.065))
            .overlay {
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .stroke(.white.opacity(0.07), lineWidth: 1)
            }
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

struct SettingsSheet: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 14) {
                Text("Yelta")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                Text("A companion launcher for Roblox. Yelta does not replace Roblox or access your Roblox password.")
                    .foregroundStyle(.secondary)
                Text("Version 1.0 • iOS")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                Spacer()
            }
            .padding(22)
            .navigationTitle("About")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

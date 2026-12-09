import Combine
import SwiftUI

// FunTok - fake demo project (all coins, gifts, videos and lives are fake)

final class Store: ObservableObject {
    @Published var coins = 1000
    @Published var liked: Set<Int> = []
}

struct Gift: Identifiable {
    let id = UUID()
    let emoji: String
    let name: String
    let cost: Int
}

let allGifts = [
    Gift(emoji: "🌹", name: "Rose", cost: 1),
    Gift(emoji: "❤️", name: "Heart", cost: 5),
    Gift(emoji: "🧸", name: "Teddy", cost: 20),
    Gift(emoji: "🎉", name: "Party", cost: 50),
    Gift(emoji: "👑", name: "Crown", cost: 99),
    Gift(emoji: "🚗", name: "Sports Car", cost: 300),
    Gift(emoji: "🦁", name: "Lion", cost: 500),
    Gift(emoji: "🚀", name: "Rocket", cost: 1000),
    Gift(emoji: "🏰", name: "Castle", cost: 2000)
]

struct FloatItem: Identifiable {
    let id = UUID()
    let emoji: String
    let x: CGFloat
}

struct FloatingEmoji: View {
    let emoji: String
    @State private var up = false
    var body: some View {
        Text(emoji)
            .font(.system(size: 44))
            .offset(y: up ? -320 : 0)
            .opacity(up ? 0 : 1)
            .onAppear { withAnimation(.easeOut(duration: 2.2)) { up = true } }
    }
}

@main
struct FunTokApp: App {
    @StateObject private var store = Store()
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(store)
                .preferredColorScheme(.dark)
        }
    }
}

struct RootView: View {
    var body: some View {
        TabView {
            FeedView().tabItem { Label("Home", systemImage: "house.fill") }
            LiveView().tabItem { Label("Live", systemImage: "dot.radiowaves.left.and.right") }
            ProfileView().tabItem { Label("Me", systemImage: "person.fill") }
        }
        .tint(.pink)
    }
}

// MARK: Gift sheet

struct GiftSheet: View {
    @EnvironmentObject var store: Store
    @Environment(\.dismiss) var dismiss
    var onSend: (String) -> Void

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Text("🪙 \(store.coins)").font(.title2.bold())
                Spacer()
                Button("Get free coins +500") { store.coins += 500 }
                    .buttonStyle(.borderedProminent)
                    .tint(.pink)
            }
            ScrollView {
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 14) {
                    ForEach(allGifts) { g in
                        Button {
                            if store.coins >= g.cost {
                                store.coins -= g.cost
                                onSend(g.emoji)
                                dismiss()
                            }
                        } label: {
                            VStack(spacing: 4) {
                                Text(g.emoji).font(.system(size: 40))
                                Text(g.name).font(.caption)
                                Text("🪙 \(g.cost)").font(.caption2).foregroundStyle(.yellow)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(Color.white.opacity(0.1))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .padding()
        .presentationDetents([.medium])
    }
}

// MARK: Feed

struct FakeVideo: Identifiable {
    let id: Int
    let user: String
    let caption: String
    let emoji: String
    let colors: [Color]
}

let fakeVideos: [FakeVideo] = [
    FakeVideo(id: 0, user: "@dance_queen", caption: "New dance challenge 💃 #fyp", emoji: "💃", colors: [.pink, .purple]),
    FakeVideo(id: 1, user: "@funny_cat", caption: "My cat did it again 😹", emoji: "🐱", colors: [.orange, .red]),
    FakeVideo(id: 2, user: "@chef_max", caption: "60 second pasta 🍝", emoji: "🍝", colors: [.yellow, .orange]),
    FakeVideo(id: 3, user: "@travel_lina", caption: "Sunset in Dubai 🌅", emoji: "🌅", colors: [.blue, .teal]),
    FakeVideo(id: 4, user: "@gamer_zed", caption: "Insane clutch 🎮", emoji: "🎮", colors: [.indigo, .black])
]

struct FeedView: View {
    var body: some View {
        ScrollView(.vertical) {
            LazyVStack(spacing: 0) {
                ForEach(fakeVideos) { v in
                    VideoCard(video: v)
                        .containerRelativeFrame([.horizontal, .vertical])
                }
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.paging)
        .ignoresSafeArea()
    }
}

struct VideoCard: View {
    @EnvironmentObject var store: Store
    let video: FakeVideo
    @State private var showGifts = false
    @State private var floats: [FloatItem] = []

    func launch(_ e: String) {
        let item = FloatItem(emoji: e, x: CGFloat.random(in: -60...60))
        floats.append(item)
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.4) {
            floats.removeAll { $0.id == item.id }
        }
    }

    var body: some View {
        ZStack {
            LinearGradient(colors: video.colors, startPoint: .topLeading, endPoint: .bottomTrailing)
            Text(video.emoji).font(.system(size: 140))

            ForEach(floats) { f in
                FloatingEmoji(emoji: f.emoji).offset(x: f.x, y: 120)
            }

            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Spacer()
                    Text(video.user).font(.headline)
                    Text(video.caption).font(.subheadline)
                }
                .padding(.leading)
                .padding(.bottom, 90)
                Spacer()
                VStack(spacing: 22) {
                    Spacer()
                    Button {
                        if store.liked.contains(video.id) { store.liked.remove(video.id) }
                        else { store.liked.insert(video.id); launch("❤️") }
                    } label: {
                        VStack {
                            Image(systemName: "heart.fill")
                                .font(.title)
                                .foregroundStyle(store.liked.contains(video.id) ? .red : .white)
                            Text(store.liked.contains(video.id) ? "12.5K" : "12.4K").font(.caption)
                        }
                    }
                    VStack { Image(systemName: "bubble.right.fill").font(.title); Text("842").font(.caption) }
                    Button { showGifts = true } label: {
                        VStack { Text("🎁").font(.title); Text("Gift").font(.caption) }
                    }
                    VStack { Image(systemName: "arrowshape.turn.up.right.fill").font(.title); Text("Share").font(.caption) }
                }
                .foregroundStyle(.white)
                .padding(.trailing, 12)
                .padding(.bottom, 90)
            }
        }
        .sheet(isPresented: $showGifts) {
            GiftSheet { launch($0) }
        }
    }
}

// MARK: Live

struct LiveView: View {
    @EnvironmentObject var store: Store
    @State private var comments: [String] = ["👋 Welcome to the live!"]
    @State private var floats: [FloatItem] = []
    @State private var showGifts = false
    @State private var viewers = 1243

    let names = ["sara", "ali", "mia", "john", "luna", "omar", "zoe"]
    let texts = ["Hi everyone! 😍", "So fun 😂", "Love this ❤️", "Sent a gift 🎁", "Amazing!! 🔥", "Hello from Egypt 🇪🇬", "Can you say hi? 🙏", "😂😂😂"]

    func launch(_ e: String) {
        let item = FloatItem(emoji: e, x: CGFloat.random(in: -80...80))
        floats.append(item)
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.4) {
            floats.removeAll { $0.id == item.id }
        }
    }

    var body: some View {
        ZStack {
            LinearGradient(colors: [.purple, .pink, .orange], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            Text("🎤").font(.system(size: 130))

            VStack {
                HStack {
                    Text("🔴 LIVE").font(.caption.bold())
                        .padding(8).background(Color.red).clipShape(Capsule())
                    Text("👁 \(viewers)").font(.caption)
                    Spacer()
                    Text("🪙 \(store.coins)").font(.caption.bold())
                }
                .padding()
                Spacer()
                ForEach(floats) { f in
                    FloatingEmoji(emoji: f.emoji).offset(x: f.x)
                }
                VStack(alignment: .leading, spacing: 4) {
                    ForEach(Array(comments.suffix(6).enumerated()), id: \.offset) { _, c in
                        Text(c)
                            .font(.subheadline)
                            .padding(.horizontal, 10).padding(.vertical, 4)
                            .background(Color.black.opacity(0.35))
                            .clipShape(Capsule())
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
                HStack(spacing: 14) {
                    Spacer()
                    Button { launch("❤️") } label: { Text("❤️").font(.largeTitle) }
                    Button { launch("😂") } label: { Text("😂").font(.largeTitle) }
                    Button { launch("😍") } label: { Text("😍").font(.largeTitle) }
                    Button { showGifts = true } label: { Text("🎁").font(.largeTitle) }
                }
                .padding()
            }
        }
        .onReceive(Timer.publish(every: 1.3, on: .main, in: .common).autoconnect()) { _ in
            let c = "\(names.randomElement() ?? "user"): \(texts.randomElement() ?? "Hi")"
            comments.append(c)
            viewers += Int.random(in: -3...8)
            if Int.random(in: 0...3) == 0 { launch(["❤️", "😍", "🔥", "👏"].randomElement() ?? "❤️") }
        }
        .sheet(isPresented: $showGifts) {
            GiftSheet { launch($0) }
        }
    }
}

// MARK: Profile

struct ProfileView: View {
    @EnvironmentObject var store: Store
    var body: some View {
        VStack(spacing: 14) {
            Text("😎").font(.system(size: 80))
                .frame(width: 120, height: 120)
                .background(Circle().fill(Color.pink.opacity(0.3)))
            HStack {
                Text("@my_fun_account").font(.title3.bold())
                Text("PLUS ✨").font(.caption.bold())
                    .padding(.horizontal, 8).padding(.vertical, 3)
                    .background(LinearGradient(colors: [.yellow, .orange], startPoint: .leading, endPoint: .trailing))
                    .foregroundStyle(.black)
                    .clipShape(Capsule())
            }
            HStack(spacing: 30) {
                VStack { Text("128").bold(); Text("Following").font(.caption) }
                VStack { Text("2.4M").bold(); Text("Followers").font(.caption) }
                VStack { Text("48.1M").bold(); Text("Likes").font(.caption) }
            }
            Text("🪙 \(store.coins) coins").font(.title2.bold())
            Button("Get free coins +500") { store.coins += 500 }
                .buttonStyle(.borderedProminent).tint(.pink)
            Text("Demo project. All coins, gifts and videos are fake.")
                .font(.caption).foregroundStyle(.secondary).padding(.top, 20)
            Spacer()
        }
        .padding(.top, 50)
    }
}

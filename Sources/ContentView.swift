import SkeletonUI
import SwiftUI

// 行数据。
private struct DemoUser: Identifiable {
    let id = UUID()
    let name: String
    let role: String

    static let placeholders = [
        DemoUser(name: "Loading User", role: "Loading Role"),
        DemoUser(name: "Loading User", role: "Loading Role"),
        DemoUser(name: "Loading User", role: "Loading Role"),
        DemoUser(name: "Loading User", role: "Loading Role")
    ]
}

// 主视图。
struct ContentView: View {
    @State private var users: [DemoUser] = []

    private var displayUsers: [DemoUser] {
        users.isEmpty ? DemoUser.placeholders : users
    }

    var body: some View {
        NavigationStack {
            List(displayUsers) { user in
                VStack(alignment: .leading, spacing: 8) {
                    Text(user.name)
                        .font(.headline)
                        .skeleton(with: users.isEmpty)

                    Text(user.role)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .skeleton(with: users.isEmpty)
                }
                .padding(.vertical, 8)
            }
            .navigationTitle("SkeletonUI")
            .task {
                guard users.isEmpty else {
                    return
                }

                try? await Task.sleep(for: .seconds(2))

                users = [
                    DemoUser(name: "Taylor", role: "iOS Engineer"),
                    DemoUser(name: "Jordan", role: "Design Systems"),
                    DemoUser(name: "Riley", role: "Product Owner"),
                    DemoUser(name: "Morgan", role: "QA Automation")
                ]
            }
        }
    }
}

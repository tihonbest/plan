import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem { Label("Сегодня", systemImage: "square.grid.2x2") }
            TasksView()
                .tabItem { Label("Задачи", systemImage: "checklist") }
            FocusView()
                .tabItem { Label("Фокус", systemImage: "timer") }
            SettingsView()
                .tabItem { Label("Настройки", systemImage: "gearshape") }
        }
        .tint(.cyan)
    }
}

struct DashboardView: View {
    private var greetingDate: String {
        Date.now.formatted(
            .dateTime.weekday(.wide).day().month(.wide)
                .locale(Locale(identifier: "ru_RU"))
        )
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("ТВОЙ ДЕНЬ")
                            .font(.caption.weight(.bold))
                            .tracking(2)
                            .foregroundStyle(.secondary)
                        Text("Привет!")
                            .font(.system(size: 36, weight: .bold, design: .rounded))
                        Text(greetingDate.capitalized)
                            .foregroundStyle(.secondary)
                    }

                    HStack(spacing: 12) {
                        SummaryCard(title: "Погода", value: "—", detail: "Подключим позже", symbol: "cloud.sun")
                        SummaryCard(title: "События", value: "0", detail: "На сегодня", symbol: "calendar")
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Text("План на день").font(.title2.bold())
                        Label("Здесь появятся твои события и задачи", systemImage: "calendar.badge.clock")
                            .foregroundStyle(.secondary)
                            .padding(.vertical, 8)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(18)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 22))
                }
                .padding(20)
            }
            .navigationBarHidden(true)
        }
    }
}

struct SummaryCard: View {
    let title: String
    let value: String
    let detail: String
    let symbol: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: symbol).font(.title2).foregroundStyle(.cyan)
            Text(title).font(.headline)
            Text(value).font(.system(size: 30, weight: .bold, design: .rounded))
            Text(detail).font(.caption).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, minHeight: 130, alignment: .leading)
        .padding(16)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))
    }
}

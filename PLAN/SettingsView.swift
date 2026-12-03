import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Приложение") {
                    LabeledContent("Название", value: "PLAN")
                    LabeledContent("Версия", value: "0.1.0")
                }
                Section("В разработке") {
                    Label("Apple Calendar", systemImage: "calendar")
                    Label("Напоминания", systemImage: "checkmark.circle")
                    Label("Погода", systemImage: "cloud.sun")
                    Label("Аналитика", systemImage: "chart.bar")
                }
            }
            .navigationTitle("Настройки")
        }
    }
}

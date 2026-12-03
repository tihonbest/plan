import SwiftUI

struct TasksView: View {
    @AppStorage("plan.tasks") private var savedTasks = ""
    @State private var newTask = ""

    private var tasks: [String] {
        savedTasks.split(separator: "\n").map(String.init)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                HStack {
                    TextField("Новая задача", text: $newTask)
                        .textFieldStyle(.roundedBorder)
                        .onSubmit(addTask)
                    Button(action: addTask) {
                        Image(systemName: "plus.circle.fill").font(.title)
                    }
                    .disabled(newTask.trimmingCharacters(in: .whitespaces).isEmpty)
                }

                if tasks.isEmpty {
                    ContentUnavailableView(
                        "Пока нет задач",
                        systemImage: "checklist",
                        description: Text("Добавь первую задачу выше")
                    )
                } else {
                    List {
                        ForEach(Array(tasks.enumerated()), id: \.offset) { index, task in
                            Text(task)
                                .swipeActions {
                                    Button(role: .destructive) {
                                        deleteTask(at: index)
                                    } label: {
                                        Label("Удалить", systemImage: "trash")
                                    }
                                }
                        }
                    }
                    .listStyle(.insetGrouped)
                }
                Spacer(minLength: 0)
            }
            .padding()
            .navigationTitle("Задачи")
        }
    }

    private func addTask() {
        let value = newTask.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !value.isEmpty else { return }
        savedTasks = (tasks + [value]).joined(separator: "\n")
        newTask = ""
    }

    private func deleteTask(at index: Int) {
        var updated = tasks
        guard updated.indices.contains(index) else { return }
        updated.remove(at: index)
        savedTasks = updated.joined(separator: "\n")
    }
}

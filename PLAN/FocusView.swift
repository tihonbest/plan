import SwiftUI
import Combine

struct FocusView: View {
    @State private var focusMinutes = 25
    @State private var remainingSeconds = 25 * 60
    @State private var isRunning = false
    @State private var isBreak = false
    private let ticker = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    private var timeText: String {
        String(format: "%02d:%02d", remainingSeconds / 60, remainingSeconds % 60)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                Spacer()
                Text(isBreak ? "Перерыв" : "Время фокусироваться")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.secondary)
                Text(timeText)
                    .font(.system(size: 76, weight: .light, design: .rounded))
                    .monospacedDigit()
                    .contentTransition(.numericText())

                HStack(spacing: 12) {
                    Button(isRunning ? "Пауза" : "Старт") {
                        isRunning.toggle()
                    }
                    .buttonStyle(.borderedProminent)
                    Button("Сброс") { resetTimer() }
                        .buttonStyle(.bordered)
                }

                Picker("Режим", selection: $isBreak) {
                    Text("Фокус").tag(false)
                    Text("Перерыв").tag(true)
                }
                .pickerStyle(.segmented)
                .onChange(of: isBreak) { _, newValue in
                    isRunning = false
                    remainingSeconds = (newValue ? 5 : focusMinutes) * 60
                }

                Stepper("Фокус: \(focusMinutes) мин", value: $focusMinutes, in: 5...90, step: 5)
                    .onChange(of: focusMinutes) { _, newValue in
                        if !isBreak {
                            remainingSeconds = newValue * 60
                            isRunning = false
                        }
                    }
                Spacer()
            }
            .padding(28)
            .navigationTitle("Pomodoro")
            .onReceive(ticker) { _ in
                guard isRunning, remainingSeconds > 0 else { return }
                remainingSeconds -= 1
                if remainingSeconds == 0 { isRunning = false }
            }
        }
    }

    private func resetTimer() {
        isRunning = false
        remainingSeconds = (isBreak ? 5 : focusMinutes) * 60
    }
}

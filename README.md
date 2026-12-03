# PLAN

**PLAN** — нативное приложение-планировщик для iPadOS на SwiftUI.

## Первая версия
- Главная панель дня
- Pomodoro-таймер
- Локальный список задач
- Основа для интеграции Apple Calendar, Reminders и погоды

## Сборка IPA
GitHub Actions собирает приложение на macOS и публикует unsigned IPA как artifact.

1. Открой вкладку **Actions** репозитория.
2. Выбери последний запуск workflow **Build PLAN IPA**.
3. Внизу страницы скачай artifact **PLAN-unsigned-IPA**.
4. Подпиши и установи IPA на iPad через Sideloadly на Windows.

Unsigned IPA не устанавливается напрямую: перед установкой его нужно подписать. Не публикуй Apple ID, пароли, сертификаты или provisioning profiles в репозитории.

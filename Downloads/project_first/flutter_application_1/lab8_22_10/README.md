# Football News App (Final Flutter Project)

## 1. Topic
Mobile application: **Football Sports News App** — новости, статьи и посты про футбол.

## 2. Technologies & Course Topics Used

- **Flutter Basics & Widgets** (Introduction, Lecture 2–5, 7):
  - MaterialApp, Scaffold, AppBar, ListView, Card, Form, TextFormField, Navigator.
- **State Management — BLoC** (Lecture 9):
  - `flutter_bloc`, разделение на `Event`, `State`, `Bloc`.
  - `AuthBloc` для авторизации, `NewsBloc` для загрузки новостей.
- **HTTP, JSON, Retrofit, Dio** (Lecture 9–10):
  - `Dio` + `Retrofit` + `json_serializable` для работы с API:
    - `https://jsonplaceholder.typicode.com/posts`
- **Animation Page**:
  - Анимация футбольного мяча и текста с помощью `flutter_animate`.
- **Firebase**:
  - Подключён `firebase_core` и `Firebase.initializeApp()` в `main.dart`.
- **SharedPreferences**:
  - Сохранение флага `isLoggedIn` после успешной авторизации.
- **Constants & Packages** (Lecture 8):
  - Папка `constants/` (`app_colors.dart`, `app_strings.dart`).
- **Localization (kk/ru)**:
  - Использован пакет `easy_localization`, настроены `kk.json` и `ru.json`.

## 3. App Structure

- **Authentication Screen** (Login):
  - Ввод email и password.
  - Валидация форм.
  - Логика авторизации через `AuthBloc`.
- **News Screen**:
  - Список постов (новостей) из API.
  - Каждый пост отображается как футбольная новость.
- **Post Detail Screen**:
  - Отдельный экран с полным текстом выбранного поста.
- **Animation Screen**:
  - Демонстрация простых анимаций, связанных с футболом.

## 4. How to Run

```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run


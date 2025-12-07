# ⚽ Football News App  
### Flutter Final Project · BLoC · Retrofit · Localization · SharedPreferences

---

## Overview

**Football News App** — это мобильное приложение на Flutter, разработанное в рамках курса по мобильной разработке.  
Основная идея — получать футбольные новости через API, просматривать посты, а также сохранять историю открытых новостей.  
Приложение использует:
- управление состоянием через **BLoC**  
- сетевые запросы через **Dio + Retrofit**  
- локальное хранение данных через **SharedPreferences**  
- многоязычность через **easy_localization**  
- анимации через **flutter_animate**

---

## Features

### **1. Football News**
- Загрузка новостей из API (JSONPlaceholder)
- Список новостей с анимациями появления
- Переход к экрану одного поста

###  **2. Post Detail**
- Просмотр выбранного поста  
- Плавная анимация показа контента  
- Автор поста  
- Автоматическое сохранение поста в историю  

###  **3. History (История просмотров)**
- Отдельный экран с историей последних открытых постов  
- Pull-to-refresh
- Ограничение — последние 10 постов
- Кнопка “Очистить историю”
- Хранение в SharedPreferences в формате JSON

### **4. Animation Screen**
- Демонстрация анимаций с использованием `flutter_animate`
- Круговое движение “футбольного мяча”
- Плавный fade-in текста

### **5. Multilingual Support (3 языка)**
Полная локализация интерфейса:
- 🇰🇿 **Қазақша (kk)**  
- 🇷🇺 **Русский (ru)**  
- 🇬🇧 **English (en)**

Переключение языка выполняется:
- мгновенно  
- на любом экране  
- через кнопку 🌐 в AppBar  

Файлы локализации:  
assets/translations/en.json
assets/translations/ru.json
assets/translations/kk.json


## 🔐 **6. Login Screen (Авторизация)**
Авторизация реализована локально (без сервера).  

**Валидация пароля:**
- минимум **8 символов**  
- минимум **1 цифра или спецсимвол**  
- локализованные сообщения об ошибках  
- сохранение `isLoggedIn = true` через SharedPreferences  

После успешного входа → открывается экран новостей.

---

## App Structure

lib/
│
├── app.dart # MaterialApp + маршруты + локализация
├── main.dart # EasyLocalization + Firebase init + BLoC providers
│
├── bloc/
│ ├── auth/ # AuthBloc, события, состояния
│ └── news/ # NewsBloc, события, состояния
│
├── data/
│ ├── models/ # Post model
│ └── network/ # API Client (Retrofit)
│
├── ui/
│ ├── screens/
│ │ ├── login_screen.dart
│ │ ├── news_screen.dart
│ │ ├── post_detail_screen.dart
│ │ ├── animation_screen.dart
│ │ └── history_screen.dart
│ │
│ └── widgets/
│ └── language_switcher.dart
│
└── constants/
├── app_colors.dart
├── text_styles_value.dart
└── app_strings.dart

📘 What I Learned
6. Работа с состояниями во Flutter (BLoC)

Подключение API через Retrofit/Dio

Анимации с flutter_animate

Многоязычность в приложениях (easy_localization)

Работа с SharedPreferences для истории

Архитектура проекта и разделение ответственности

Правильная структура Flutter-приложения

7.Future Improvements
Firebase Authentication (реальный логин)

Избранные посты (Favorites)

Темная/светлая темы

Поиск и фильтры новостей

Push-уведомления


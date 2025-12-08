import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:lab8_22_10/constants/app_colors.dart';
import 'package:lab8_22_10/constants/text_styles_value.dart';
import '../widgets/language_switcher.dart';

class OptionsScreen extends StatefulWidget {
  const OptionsScreen({super.key});

  @override
  State<OptionsScreen> createState() => _OptionsScreenState();
}

class _OptionsScreenState extends State<OptionsScreen> {
  String _email = '';
  String _currentLanguage = '';

  @override
  void initState() {
    super.initState();
    _loadUser(); // здесь context не нужен — можно звать в initState
  }

  /// здесь уже можно использовать context.locale
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _detectLanguage();
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _email = prefs.getString('user_email') ?? 'Unknown';
    });
  }

  void _detectLanguage() {
    final code = context.locale.languageCode;
    setState(() {
      if (code == 'kk') {
        _currentLanguage = 'Қазақша';
      } else if (code == 'ru') {
        _currentLanguage = 'Русский';
      } else {
        _currentLanguage = 'English';
      }
    });
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLoggedIn');
    Navigator.pushReplacementNamed(context, '/login');
  }

  Future<void> _resetApp() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Navigator.pushReplacementNamed(context, '/login');
  }

  void _goToNews() {
    Navigator.pushReplacementNamed(context, '/news');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'options'.tr(), // ключ из твоего JSON
          style: AppTextStyles.px12blue.copyWith(fontSize: 18),
        ),
        actions: const [
          LanguageSwitcher(),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Информация о пользователе",
              style: AppTextStyles.px12blue.copyWith(fontSize: 18),
            ),
            const SizedBox(height: 20),

            _buildRow("Эл. почта", _email),
            _buildRow("Язык", _currentLanguage),

            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _goToNews,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text("Назад к новостям"),
            ),

            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _logout,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text(
                "Выйти",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: _resetApp,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text("Вернуться к логину / Сбросить приложение"),
            ),
          ],
        ),
      ),

      // NAV BAR с 4 вкладками
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3, // 0 - news, 1 - animation, 2 - history, 3 - options
        selectedItemColor: AppColors.secondary,
        unselectedItemColor: AppColors.LightGreyColor,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.article),
            label: 'news'.tr(),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.animation),
            label: 'animation'.tr(),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.history),
            label: 'history'.tr(),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings),
            label: 'options'.tr(), // тоже из JSON
          ),
        ],
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/news');
          } else if (index == 1) {
            Navigator.pushReplacementNamed(context, '/animation');
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/history');
          } else if (index == 3) {
            // уже здесь
          }
        },
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.px12blue),
          Flexible(
            child: Text(
              value,
              style: AppTextStyles.superSmall,
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

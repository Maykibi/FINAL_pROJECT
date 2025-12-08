import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:lab8_22_10/constants/app_colors.dart';
import 'package:lab8_22_10/constants/text_styles_value.dart';

import '../../data/models/post.dart';
import '../widgets/language_switcher.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Post> _historyPosts = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString('history_posts');

    if (jsonString == null) {
      setState(() {
        _historyPosts = [];
      });
      return;
    }

    try {
      final List<dynamic> list = jsonDecode(jsonString);
      setState(() {
        _historyPosts = list
            .map((e) => Post.fromJson(e as Map<String, dynamic>))
            .toList();
      });
    } catch (_) {
      setState(() {
        _historyPosts = [];
      });
    }
  }

  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('history_posts');
    setState(() {
      _historyPosts = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'history_title'.tr(),
          style: AppTextStyles.px12blue.copyWith(fontSize: 18),
        ),
        actions: [
          IconButton(
            onPressed: _historyPosts.isEmpty ? null : _clearHistory,
            icon: const Icon(Icons.delete_outline),
            tooltip: 'clear_history'.tr(),
          ),
          const LanguageSwitcher(),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2, // HISTORY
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
            label: 'options'.tr(),
          ),
        ],
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/news');
          } else if (index == 1) {
            Navigator.pushReplacementNamed(context, '/animation');
          } else if (index == 2) {
            // уже тут
          } else if (index == 3) {
            Navigator.pushReplacementNamed(context, '/options');
          }
        },
      ),
    );
  }

  Widget _buildBody() {
    if (_historyPosts.isEmpty) {
      return Center(
        child: Text(
          'no_history'.tr(),
          style: AppTextStyles.superSmall,
          textAlign: TextAlign.center,
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadHistory,
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _historyPosts.length,
        itemBuilder: (context, index) {
          final post = _historyPosts[index];

          final item = Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.history),
              title: Text(
                post.title,
                style: AppTextStyles.px12blue,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text(
                post.body,
                style: AppTextStyles.superSmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/post',
                  arguments: post.id,
                );
              },
            ),
          );

          return item
              .animate()
              .fadeIn(duration: 400.ms, delay: (index * 40).ms)
              .slideX(begin: 0.1, end: 0, curve: Curves.easeOut);
        },
      ),
    );
  }
}

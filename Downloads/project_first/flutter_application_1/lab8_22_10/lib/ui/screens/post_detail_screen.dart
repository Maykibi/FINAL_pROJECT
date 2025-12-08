import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:lab8_22_10/constants/app_colors.dart';
import 'package:lab8_22_10/constants/text_styles_value.dart';

import '../../bloc/news/news_bloc.dart';
import '../../bloc/news/news_event.dart';
import '../../bloc/news/news_state.dart';
import '../../data/models/post.dart';
import '../widgets/settings_button.dart';

class PostDetailScreen extends StatefulWidget {
  final int postId;

  const PostDetailScreen({super.key, required this.postId});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  bool _savedToHistory = false;

  @override
  void initState() {
    super.initState();
    context.read<NewsBloc>().add(LoadPostById(widget.postId));
  }

  Future<void> _addPostToHistory(Post post) async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString('history_posts');

    List<dynamic> list = [];
    if (jsonString != null) {
      try {
        list = jsonDecode(jsonString);
      } catch (_) {
        list = [];
      }
    }

    list.removeWhere((e) => e['id'] == post.id);
    list.insert(0, post.toJson());

    if (list.length > 10) {
      list = list.sublist(0, 10);
    }

    await prefs.setString('history_posts', jsonEncode(list));
  }

  void _goBack() {
    context.read<NewsBloc>().add(LoadNews());
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        _goBack();
        return false;
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: _goBack,
          ),
          title: Text(
            '${"post".tr()} #${widget.postId}',
            style: AppTextStyles.px12blue.copyWith(fontSize: 18),
          ),
          actions: const [
            SettingsButton(),
          ],
        ),
        body: BlocBuilder<NewsBloc, NewsState>(
          builder: (context, state) {
            if (state is NewsLoading) {
              return Center(
                child: Text('loading'.tr(), style: AppTextStyles.superSmall),
              );
            }

            if (state is PostLoaded) {
              final post = state.post;

              if (!_savedToHistory) {
                _savedToHistory = true;
                _addPostToHistory(post);
              }

              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '[Football] ${post.title}',
                      style: AppTextStyles.px12blue.copyWith(fontSize: 22),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.person, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          '${"author".tr()}: User ${post.userId}',
                          style: AppTextStyles.superSmall,
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          post.body,
                          style:
                              AppTextStyles.px10blue.copyWith(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              )
                  .animate()
                  .fadeIn(duration: 400.ms)
                  .scale(
                    begin: const Offset(0.98, 0.98),
                    end: const Offset(1, 1),
                    curve: Curves.easeOut,
                  );
            }

            if (state is NewsError) {
              return Center(
                child: Text(
                  'error'.tr(),
                  style: AppTextStyles.superSmall,
                ),
              );
            }

            return Center(
              child: Text('loading'.tr(), style: AppTextStyles.superSmall),
            );
          },
        ),
      ),
    );
  }
}

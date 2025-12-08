import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:lab8_22_10/constants/app_colors.dart';
import 'package:lab8_22_10/constants/text_styles_value.dart';

import '../../bloc/news/news_bloc.dart';
import '../../bloc/news/news_event.dart';
import '../../bloc/news/news_state.dart';
import '../../data/models/post.dart';
import '../widgets/language_switcher.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<NewsBloc>().add(LoadNews());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'news_title'.tr(),
          style: AppTextStyles.px12blue.copyWith(fontSize: 18),
        ),
        actions: const [
          LanguageSwitcher(),
        ],
      ),
      body: BlocBuilder<NewsBloc, NewsState>(
        builder: (context, state) {
          if (state is NewsLoading) {
            return Center(
              child: Text('loading'.tr(), style: AppTextStyles.superSmall),
            );
          }

          if (state is NewsLoaded) {
            return _buildList(state.posts);
          }

          if (state is NewsError) {
            return Center(
              child: Text(
                'error'.tr(),
                style: AppTextStyles.superSmall,
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0, // NEWS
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
            // уже здесь
          } else if (index == 1) {
            Navigator.pushReplacementNamed(context, '/animation');
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/history');
          } else if (index == 3) {
            Navigator.pushReplacementNamed(context, '/options');
          }
        },
      ),
    );
  }

  Widget _buildList(List<Post> posts) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];

        final item = Card(
          elevation: 3,
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: const Icon(Icons.sports_soccer),
            title: Text(
              '[Football] ${post.title}',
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
    );
  }
}

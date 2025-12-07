import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/network/api_client.dart';
import 'news_event.dart';
import 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final ApiClient api; // 👈 клиент API

  NewsBloc(this.api) : super(NewsInitial()) {
    on<LoadNews>(_loadNews);
    on<LoadPostById>(_loadPost);
  }

  Future<void> _loadNews(LoadNews event, Emitter<NewsState> emit) async {
    emit(NewsLoading());
    try {
      final posts = await api.getPosts();
      emit(NewsLoaded(posts.take(20).toList()));
    } catch (e) {
      emit(NewsError("Error loading football news"));
    }
  }

  Future<void> _loadPost(LoadPostById event, Emitter<NewsState> emit) async {
    emit(NewsLoading());
    try {
      final post = await api.getPost(event.id);
      emit(PostLoaded(post));
    } catch (e) {
      emit(NewsError("Error loading post"));
    }
  }
}

import 'package:equatable/equatable.dart';
import '../../data/models/post.dart';

/// Базовый класс состояний
abstract class NewsState extends Equatable {
  @override
  List<Object?> get props => [];
}

/// Начальное состояние
class NewsInitial extends NewsState {}

/// Состояние загрузки
class NewsLoading extends NewsState {}

/// Список новостей загружен
class NewsLoaded extends NewsState {
  final List<Post> posts;

  NewsLoaded(this.posts);

  @override
  List<Object?> get props => [posts];
}

/// Один пост загружен
class PostLoaded extends NewsState {
  final Post post;

  PostLoaded(this.post);

  @override
  List<Object?> get props => [post];
}

/// Ошибка загрузки
class NewsError extends NewsState {
  final String message;

  NewsError(this.message);

  @override
  List<Object?> get props => [message];
}

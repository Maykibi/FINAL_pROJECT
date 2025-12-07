import 'package:equatable/equatable.dart';

/// Все события для NewsBloc
abstract class NewsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

/// Загрузка списка новостей (posts)
class LoadNews extends NewsEvent {}

/// Загрузка одного поста по id
class LoadPostById extends NewsEvent {
  final int id;

  LoadPostById(this.id);

  @override
  List<Object?> get props => [id];
}

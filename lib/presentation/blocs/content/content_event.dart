import 'package:equatable/equatable.dart';

abstract class ContentEvent extends Equatable {
  const ContentEvent();

  @override
  List<Object?> get props => [];
}

class ContentLoadRequested extends ContentEvent {
  final int page;
  final int perPage;

  const ContentLoadRequested({
    this.page = 1,
    this.perPage = 20,
  });

  @override
  List<Object?> get props => [page, perPage];
}

class ContentDetailRequested extends ContentEvent {
  final String id;

  const ContentDetailRequested({required this.id});

  @override
  List<Object?> get props => [id];
}

class ContentSearchRequested extends ContentEvent {
  final String query;

  const ContentSearchRequested({required this.query});

  @override
  List<Object?> get props => [query];
}

class ContentByCategoryRequested extends ContentEvent {
  final String categoryId;

  const ContentByCategoryRequested({required this.categoryId});

  @override
  List<Object?> get props => [categoryId];
}

class ContentByGenreRequested extends ContentEvent {
  final String slug;

  const ContentByGenreRequested({required this.slug});

  @override
  List<Object?> get props => [slug];
}

class ContentByTypeRequested extends ContentEvent {
  final String type;

  const ContentByTypeRequested({required this.type});

  @override
  List<Object?> get props => [type];
}

class SimilarContentRequested extends ContentEvent {
  final String id;

  const SimilarContentRequested({required this.id});

  @override
  List<Object?> get props => [id];
}

class CategoriesLoadRequested extends ContentEvent {}

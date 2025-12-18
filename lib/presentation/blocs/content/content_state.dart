import 'package:equatable/equatable.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/content_model.dart';

abstract class ContentState extends Equatable {
  const ContentState();

  @override
  List<Object?> get props => [];
}

class ContentInitial extends ContentState {}

class ContentLoading extends ContentState {}

class ContentLoadingMore extends ContentState {}

class ContentLoaded extends ContentState {
  final List<ContentModel> content;
  final bool hasMore;
  final int currentPage;

  const ContentLoaded({
    required this.content,
    required this.hasMore,
    required this.currentPage,
  });

  @override
  List<Object?> get props => [content, hasMore, currentPage];
}

class ContentDetailLoaded extends ContentState {
  final ContentModel content;

  const ContentDetailLoaded({required this.content});

  @override
  List<Object?> get props => [content];
}

class ContentSearchLoaded extends ContentState {
  final List<ContentModel> content;
  final String query;

  const ContentSearchLoaded({
    required this.content,
    required this.query,
  });

  @override
  List<Object?> get props => [content, query];
}

class CategoriesLoaded extends ContentState {
  final List<CategoryModel> categories;

  const CategoriesLoaded({required this.categories});

  @override
  List<Object?> get props => [categories];
}

class ContentError extends ContentState {
  final String message;

  const ContentError({required this.message});

  @override
  List<Object?> get props => [message];
}

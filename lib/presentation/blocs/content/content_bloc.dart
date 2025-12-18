import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/content_repository_impl.dart';
import 'content_event.dart';
import 'content_state.dart';

class ContentBloc extends Bloc<ContentEvent, ContentState> {
  final ContentRepository contentRepository;

  ContentBloc({required this.contentRepository}) : super(ContentInitial()) {
    on<ContentLoadRequested>(_onContentLoadRequested);
    on<ContentDetailRequested>(_onContentDetailRequested);
    on<ContentSearchRequested>(_onContentSearchRequested);
    on<ContentByCategoryRequested>(_onContentByCategoryRequested);
    on<ContentByGenreRequested>(_onContentByGenreRequested);
    on<ContentByTypeRequested>(_onContentByTypeRequested);
    on<SimilarContentRequested>(_onSimilarContentRequested);
    on<CategoriesLoadRequested>(_onCategoriesLoadRequested);
  }

  Future<void> _onContentLoadRequested(
    ContentLoadRequested event,
    Emitter<ContentState> emit,
  ) async {
    if (event.page == 1) {
      emit(ContentLoading());
    } else {
      emit(ContentLoadingMore());
    }

    final result = await contentRepository.getContent(
      page: event.page,
      perPage: event.perPage,
    );

    result.fold(
      (failure) => emit(ContentError(message: failure.message)),
      (content) => emit(ContentLoaded(
        content: content,
        hasMore: content.length >= event.perPage,
        currentPage: event.page,
      )),
    );
  }

  Future<void> _onContentDetailRequested(
    ContentDetailRequested event,
    Emitter<ContentState> emit,
  ) async {
    emit(ContentLoading());

    final result = await contentRepository.getContentDetail(event.id);
    result.fold(
      (failure) => emit(ContentError(message: failure.message)),
      (content) => emit(ContentDetailLoaded(content: content)),
    );
  }

  Future<void> _onContentSearchRequested(
    ContentSearchRequested event,
    Emitter<ContentState> emit,
  ) async {
    emit(ContentLoading());

    final result = await contentRepository.searchContent(event.query);
    result.fold(
      (failure) => emit(ContentError(message: failure.message)),
      (content) => emit(ContentSearchLoaded(
        content: content,
        query: event.query,
      )),
    );
  }

  Future<void> _onContentByCategoryRequested(
    ContentByCategoryRequested event,
    Emitter<ContentState> emit,
  ) async {
    emit(ContentLoading());

    final result = await contentRepository.getContentByCategory(event.categoryId);
    result.fold(
      (failure) => emit(ContentError(message: failure.message)),
      (content) => emit(ContentLoaded(
        content: content,
        hasMore: false,
        currentPage: 1,
      )),
    );
  }

  Future<void> _onContentByGenreRequested(
    ContentByGenreRequested event,
    Emitter<ContentState> emit,
  ) async {
    emit(ContentLoading());

    final result = await contentRepository.getContentByGenre(event.slug);
    result.fold(
      (failure) => emit(ContentError(message: failure.message)),
      (content) => emit(ContentLoaded(
        content: content,
        hasMore: false,
        currentPage: 1,
      )),
    );
  }

  Future<void> _onContentByTypeRequested(
    ContentByTypeRequested event,
    Emitter<ContentState> emit,
  ) async {
    emit(ContentLoading());

    final result = await contentRepository.getContentByType(event.type);
    result.fold(
      (failure) => emit(ContentError(message: failure.message)),
      (content) => emit(ContentLoaded(
        content: content,
        hasMore: false,
        currentPage: 1,
      )),
    );
  }

  Future<void> _onSimilarContentRequested(
    SimilarContentRequested event,
    Emitter<ContentState> emit,
  ) async {
    emit(ContentLoading());

    final result = await contentRepository.getSimilarContent(event.id);
    result.fold(
      (failure) => emit(ContentError(message: failure.message)),
      (content) => emit(ContentLoaded(
        content: content,
        hasMore: false,
        currentPage: 1,
      )),
    );
  }

  Future<void> _onCategoriesLoadRequested(
    CategoriesLoadRequested event,
    Emitter<ContentState> emit,
  ) async {
    emit(ContentLoading());

    final result = await contentRepository.getCategories();
    result.fold(
      (failure) => emit(ContentError(message: failure.message)),
      (categories) => emit(CategoriesLoaded(categories: categories)),
    );
  }
}

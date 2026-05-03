part of 'news_api_cubit.dart';

@immutable
sealed class NewsApiState {}

final class NewsApiInitial extends NewsApiState {}

final class NewsApiloading extends NewsApiState {}

final class NewsApiloaded extends NewsApiState {
  List<ArticleModel> articles;
  NewsApiloaded({required this.articles});
}

final class NewsApiError extends NewsApiState {
  final String messege;
  NewsApiError({required this.messege});
}

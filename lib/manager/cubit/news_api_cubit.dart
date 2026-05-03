import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:untitled3/models/article_model.dart';
import 'package:untitled3/services/articles.dart';

part 'news_api_state.dart';

class NewsApiCubit extends Cubit<NewsApiState> {
  NewsApiCubit() : super(NewsApiInitial());
  Future<void> getNews() async {
    try {
      emit(NewsApiloading());
      List<ArticleModel> articles = await Articles().getArticle();
      emit(NewsApiloaded(articles: articles));
    } catch (e) {
      emit(NewsApiError(messege: e.toString()));
    }
  }
}

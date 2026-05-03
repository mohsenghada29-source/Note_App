import 'package:dio/dio.dart';
import 'package:untitled3/models/article_model.dart';

class Articles {
  Dio dio = Dio();
  Future<List<ArticleModel>> getArticle() async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines/sources?category=business&apiKey=60dd4a4d71f841c0b38177011d1b04bf",
      );
      List<dynamic> data = response.data["sources"];
      return data.map
      ((jsonData) 
      => ArticleModel.fromJson(jsonData)
      ).toList();
    } catch (e) {
      throw (e);
    }
  }
}

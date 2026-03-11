import 'package:newsapp/model/article.dart';
import 'package:dio/dio.dart';

class NewsService {

  final Dio dio = Dio();

  Future<List<Article>> getNews() async {

    try {

      final response = await dio.get(
        "https://newsapi.org/v2/top-headlines",
        queryParameters: {
          "country": "us",
          "apiKey": "2ad1f38aa6ad4e4795f40a94a88af830"
        },
      );

      List articles = response.data["articles"];

      return articles.map((e) => Article.fromJson(e)).toList();

    } on DioException catch (e) {

      print("Dio error: ${e.message}");

      throw Exception("Failed to load news");

    } catch (e) {

      print("Unexpected error: $e");

      throw Exception("Something went wrong");

    }
  }
}
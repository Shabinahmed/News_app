import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive_flutter/hive_flutter.dart';
import '../models/article.dart';

class NewsService {
  final String _apiKey = 'd39b69d9c09a4b9d85e3ef200a1ecb41';
  final String _baseUrl = 'https://newsapi.org/v2';
  final Box _cacheBox = Hive.box('newsCache');

  Future<List<Article>> fetchTopHeadlines({String category = 'general'}) async {
    String cacheKey = 'articles_$category';

    try {
      final response = await http.get(Uri.parse(
          '$_baseUrl/top-headlines?country=us&category=$category&apiKey=$_apiKey'));

      if (response.statusCode == 200) {
        final List articlesJson = json.decode(response.body)['articles'];
        final articles =
        articlesJson.map((json) => Article.fromJson(json)).toList();

        // cache articles as JSON
        _cacheBox.put(cacheKey, jsonEncode(articlesJson));
        return articles;
      } else {
        throw Exception('Failed to load news');
      }
    } catch (e) {
      // if API fails, load from cache
      if (_cacheBox.containsKey(cacheKey)) {
        final cachedData = _cacheBox.get(cacheKey);
        final List cachedJson = jsonDecode(cachedData);
        return cachedJson.map((json) => Article.fromJson(json)).toList();
      } else {
        throw Exception('No cached data available');
      }
    }
  }
}

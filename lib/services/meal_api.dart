import 'package:dio/dio.dart';

class MealApi {
  MealApi(this._client);
  final Dio _client;

  Future<List<Map<String, dynamic>>> categories() =>
      _get('categories.php', key: 'categories');

  Future<List<Map<String, dynamic>>> meals(String category) =>
      _get('filter.php', query: {'c': category});

  Future<List<Map<String, dynamic>>> search(String name, CancelToken cancel) =>
      _get('search.php', query: {'s': name}, cancel: cancel);

  Future<Map<String, dynamic>> recipe(String? id) async {
    final results = id == null
        ? await _get('random.php')
        : await _get('lookup.php', query: {'i': id});
    if (results.isEmpty) throw const FormatException('Missing recipe');
    return results.first;
  }

  Future<List<Map<String, dynamic>>> _get(
    String path, {
    String key = 'meals',
    Map<String, String>? query,
    CancelToken? cancel,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      path,
      queryParameters: query,
      cancelToken: cancel,
    );
    final data = response.data;
    if (data == null || !data.containsKey(key)) {
      throw const FormatException('Unexpected TheMealDB response');
    }
    // A search without matches returns {"meals": null}.
    final rows = data[key] as List? ?? const [];
    return rows.cast<Map<String, dynamic>>();
  }
}

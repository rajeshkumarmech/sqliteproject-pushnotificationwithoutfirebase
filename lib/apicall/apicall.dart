import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:sqlproject/model/postmodel.dart';

Future<List<Post>> fetchPostsFromApi() async {
  Dio dio = Dio();

  dio.options.headers = {
    "Accept": "application/json",
    "User-Agent": "FlutterApp/1.0" // Some APIs require a User-Agent
  };

  final response = await dio.get(
    'https://jsonplaceholder.typicode.com/posts',
    options: Options(
      validateStatus: (status) => status! < 500, // avoid throwing on 403
    ),
  );

  if (response.statusCode == 200) {
    List jsonList;
    if (response.data is String) {
      jsonList = json.decode(response.data);
    } else {
      jsonList = response.data;
    }
    return jsonList.map((e) => Post.fromJson(e)).toList();
  } else {
    throw Exception(
        'Failed to load posts from API, status code: ${response.statusCode}');
  }
}

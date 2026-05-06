import 'package:dio/dio.dart';

class PostRepo {
  final dio = Dio();

  Future<List<dynamic>> getPostList() async {
    final response = await dio.get(
      'https://jsonplaceholder.typicode.com/posts',
    );
    return response.data;
  }
}

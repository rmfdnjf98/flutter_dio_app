import 'package:dio/dio.dart';
import 'package:flutter_dio_app/post.dart';

final dio = Dio();

Future<Map<String, dynamic>> getPostOne(int id) async {
  final response = await dio.get(
    'https://jsonplaceholder.typicode.com/posts/$id',
  );
  print(response); // dynamic타입

  Map<String, dynamic> data = response.data;
  return data;
}

// 전체
Future<List<dynamic>> getPostList() async {
  final response = await dio.get('https://jsonplaceholder.typicode.com/posts');
  // print(response.data.runtimeType);
  // print(response.data);
  return response.data;
}

void main() async {
  List<dynamic> list = await getPostList();
  List<Post> post = list.map((e) => Post.fromMap(e)).toList();

  print(post[0].id);
  print(post[1].id);
}

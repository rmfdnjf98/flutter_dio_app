import 'package:flutter_dio_app/post.dart';
import 'package:flutter_dio_app/post_repo.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 창고 데이터 타입

class HomeModel {
  List<Post> posts;

  HomeModel(this.posts);
}

// 창고
class HomeVM extends Notifier<HomeModel?> {
  // 필드 초기화(메서드는 X)
  final repo = PostRepo();

  @override
  HomeModel? build() {
    init();
    return null;
  }

  Future<void> init() async {
    List<dynamic> list = await repo.getPostList();
    List<Post> posts = list.map((e) => Post.fromMap(e)).toList();
    state = HomeModel(posts);
  }
}

// 창고 관리자
final homeProvider = NotifierProvider<HomeVM, HomeModel?>(
  () {
    return HomeVM();
  },
);

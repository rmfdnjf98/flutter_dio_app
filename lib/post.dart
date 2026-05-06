class Post {
  final int id;
  final String title;
  final String body;
  int userId;

  //이름 있는 생성자
  Post.fromMap(Map<String, dynamic> m)
    : id = m["id"],
      title = m["title"],
      body = m["body"],
      userId = m["userId"];

  Post({
    required this.id,
    required this.title,
    required this.body,
    required this.userId,
  });
}

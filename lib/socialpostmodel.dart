class PostModel {
  final int id;
  final String username;
  final String title;
  final String img;
  final String description;
  final String createdAt;
  int likes;
  int commentsCount;
  bool isLiked;

  PostModel({
    required this.id,
    required this.username,
    required this.title,
    required this.img,
    required this.description,
    required this.createdAt,
    required this.likes,
    this.isLiked = false,
    this.commentsCount = 0,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'] ?? 0,
      username: json['username'] ?? "",
      title: json['title'] ?? "",
      img: json['img'] ?? "",
      description: json['short_description'] ?? "",
      createdAt: json['created_at'] ?? "",
      likes: json['likes'] == null
          ? 0
          : int.parse(json['likes'].toString()),
      commentsCount: json['total_comments'] == null
          ? 0
          : int.parse(json['total_comments'].toString()),
    );
  }
}

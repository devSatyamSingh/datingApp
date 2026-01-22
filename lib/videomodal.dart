class VideoModel {
  int id;
  String name;
  String videoUrl;
  String description;

  VideoModel({
    required this.id,
    required this.name,
    required this.videoUrl,
    required this.description,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json["id"],
      name: json["name"],
      videoUrl: json["video_url"],
      description: json["description"],
    );
  }
}

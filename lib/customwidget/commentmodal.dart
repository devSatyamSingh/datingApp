class CommentModel {
  int id;
  String username;
  String comment;
  String date;
  List<ReplyModel> replies;

  CommentModel({
    required this.id,
    required this.username,
    required this.comment,
    required this.date,
    required this.replies,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    var replyList = json['replies'];
    return CommentModel(
      id: json['id'] ?? 0,
      username: json['username'] ?? "Unknown",
      comment: json['comment'] ?? "",
      date: json['created_at'] ?? "",
      replies: replyList == null ? [] : (replyList as List).map((e) => ReplyModel.fromJson(e)).toList(),
    );
  }
}

class ReplyModel {
  int id;
  String sender;
  String receiver;
  String reply;

  ReplyModel({
    required this.id,
    required this.sender,
    required this.receiver,
    required this.reply,
  });

  factory ReplyModel.fromJson(Map<String, dynamic> json) {
    return ReplyModel(
      id: json['id'] ?? 0,
      sender: json['sender'] ?? "Unknown",
      receiver: json['receiver'] ?? "",
      reply: json['reply'] ?? "",
    );
  }
}



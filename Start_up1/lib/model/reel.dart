class Reel {
  final String videoUrl;
  final String username;
  final String profileImage;
  final String audioName;
  int likesCount;
  int commentsCount;
  int sharesCount;
  bool isLiked;
  List<CommentModel> comments;
  String dis = "";
  Reel({
    required this.videoUrl,
    required this.username,
    required this.profileImage,
    required this.audioName,
    this.likesCount = 0,
    this.commentsCount = 0,
    this.sharesCount = 0,
    this.isLiked = false,
    this.comments = const [],
    this.dis = "",
  });
}

class CommentModel {
  String id;
  String username;
  String userImage;
  String text;
  List<CommentModel> replies;

  CommentModel({
    required this.id,
    required this.username,
    required this.userImage,
    required this.text,
    this.replies = const [],
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'username': username,
    'userImage': userImage,
    'text': text,
    'replies': replies.map((r) => r.toJson()).toList(),
  };

  factory CommentModel.fromJson(Map<String, dynamic> json) => CommentModel(
    id: json['id'],
    username: json['username'],
    userImage: json['userImage'],
    text: json['text'],
    replies: (json['replies'] as List)
        .map((r) => CommentModel.fromJson(r))
        .toList(),
  );
}

class VideoPost {
  final String id;
  final String videoUrl; // asset or network
  final String caption;
  final String username;
  int likes;
  int comments;
  bool isLiked;

  VideoPost({
    required this.id,
    required this.videoUrl,
    required this.caption,
    required this.username,
    this.likes = 0,
    this.comments = 0,
    this.isLiked = false,
  });

  void toggleLike() {
    isLiked = !isLiked;
    likes += isLiked ? 1 : -1;
    if (likes < 0) likes = 0;
  }
}


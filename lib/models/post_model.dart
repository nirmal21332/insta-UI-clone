class PostModel {
  final String id;
  final String username;
  final String userAvatar;
  final List<String> images; // Multiple images for carousel
  final String caption;
  final int likesCount;
  final int commentsCount;
  final DateTime timestamp;
  final bool isLiked;
  final bool isSaved;

  PostModel({
    required this.id,
    required this.username,
    required this.userAvatar,
    required this.images,
    required this.caption,
    required this.likesCount,
    required this.commentsCount,
    required this.timestamp,
    this.isLiked = false,
    this.isSaved = false,
  });

  // Copy with for state updates
  PostModel copyWith({
    String? id,
    String? username,
    String? userAvatar,
    List<String>? images,
    String? caption,
    int? likesCount,
    int? commentsCount,
    DateTime? timestamp,
    bool? isLiked,
    bool? isSaved,
  }) {
    return PostModel(
      id: id ?? this.id,
      username: username ?? this.username,
      userAvatar: userAvatar ?? this.userAvatar,
      images: images ?? this.images,
      caption: caption ?? this.caption,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      timestamp: timestamp ?? this.timestamp,
      isLiked: isLiked ?? this.isLiked,
      isSaved: isSaved ?? this.isSaved,
    );
  }
}

class StoryModel {
  final String id;
  final String username;
  final String avatar;
  final bool isViewed;

  StoryModel({
    required this.id,
    required this.username,
    required this.avatar,
    this.isViewed = false,
  });
}

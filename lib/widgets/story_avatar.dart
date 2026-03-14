import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/post_model.dart';
import '../utils/constants.dart';

class StoryAvatar extends StatelessWidget {
  final StoryModel story;

  const StoryAvatar({super.key, required this.story});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          Container(
            width: AppConstants.storyAvatarSize,
            height: AppConstants.storyAvatarSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: story.isViewed
                  ? null
                  : const LinearGradient(
                      colors: [
                        Color(0xFFFCAF45),
                        Color(0xFFF77737),
                        Color(0xFFC13584),
                      ],
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                    ),
            ),
            padding: const EdgeInsets.all(2),
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(2),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: story.avatar,
                  width: AppConstants.storyAvatarSize - 8,
                  height: AppConstants.storyAvatarSize - 8,
                  fit: BoxFit.cover,
                  placeholder: (context, url) =>
                      Container(color: Colors.grey[300]),
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.person),
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            width: AppConstants.storyAvatarSize,
            child: Text(
              story.username,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

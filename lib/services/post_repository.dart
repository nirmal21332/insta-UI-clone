import 'dart:math';
import '../models/post_model.dart';
import '../utils/constants.dart';

class PostRepository {
  int _postIdCounter = 0;

  /// Fetch posts with network delay simulation
  Future<List<PostModel>> fetchPosts({int page = 0}) async {
    // Simulate network delay
    await Future.delayed(AppConstants.networkDelay);

    // Generate sample posts
    return List.generate(AppConstants.postsPerPage, (index) {
      final postIndex = (page * AppConstants.postsPerPage) + index;
      return _generatePost(postIndex);
    });
  }

  /// Fetch stories
  Future<List<StoryModel>> fetchStories() async {
    await Future.delayed(const Duration(milliseconds: 800));

    return List.generate(
      10,
      (index) => StoryModel(
        id: 'story_$index',
        username: _getRandomUsername(),
        avatar: AppConstants
            .sampleAvatars[index % AppConstants.sampleAvatars.length],
        isViewed: Random().nextBool(),
      ),
    );
  }

  PostModel _generatePost(int index) {
    final random = Random(index);
    final imageCount = random.nextInt(3) + 1; // 1-3 images

    return PostModel(
      id: 'post_${_postIdCounter++}',
      username: _getRandomUsername(),
      userAvatar:
          AppConstants.sampleAvatars[index % AppConstants.sampleAvatars.length],
      images: List.generate(
        imageCount,
        (i) =>
            '${AppConstants.sampleImages[i % AppConstants.sampleImages.length]}&sig=$index$i',
      ),
      caption: _getRandomCaption(),
      likesCount: random.nextInt(10000) + 100,
      commentsCount: random.nextInt(500) + 10,
      timestamp: DateTime.now().subtract(Duration(hours: random.nextInt(24))),
    );
  }

  String _getRandomUsername() {
    final usernames = [
      'john_doe',
      'travel_diaries',
      'foodie_zone',
      'tech_guru',
      'fitness_freak',
      'nature_lover',
      'art_gallery',
      'music_vibes',
      'adventure_seeker',
      'book_worm',
      'coffee_addict',
      'sunset_chaser',
    ];
    return usernames[Random().nextInt(usernames.length)];
  }

  String _getRandomCaption() {
    final captions = [
      'Amazing day! 🌟 #blessed #grateful',
      'Living my best life 💯',
      'Throwback to better times ✨',
      'New adventures await 🚀',
      'Just another day in paradise 🌴',
      'Making memories 📸',
      'Chasing dreams 💭',
      'Good vibes only ✌️',
    ];
    return captions[Random().nextInt(captions.length)];
  }
}

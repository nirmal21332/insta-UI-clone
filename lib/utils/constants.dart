class AppConstants {
  // Network delay simulation
  static const networkDelay = Duration(milliseconds: 1500);

  // Pagination
  static const postsPerPage = 10;
  static const scrollThreshold = 2; // Posts before end to trigger load

  // Spacing
  static const horizontalPadding = 16.0;
  static const verticalPadding = 8.0;

  // Story avatar size
  static const storyAvatarSize = 70.0;

  // Sample image URLs (using Unsplash for demo)
  static const sampleAvatars = [
    'https://i.pravatar.cc/150?img=1',
    'https://i.pravatar.cc/150?img=2',
    'https://i.pravatar.cc/150?img=3',
    'https://i.pravatar.cc/150?img=4',
    'https://i.pravatar.cc/150?img=5',
  ];

  static const sampleImages = [
    'https://picsum.photos/800/800?random=1',
    'https://picsum.photos/800/800?random=2',
    'https://picsum.photos/800/800?random=3',
    'https://picsum.photos/800/800?random=4',
    'https://picsum.photos/800/800?random=5',
  ];
}

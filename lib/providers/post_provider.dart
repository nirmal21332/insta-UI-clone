import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/post_model.dart';
import '../services/post_repository.dart';

// Repository provider
final postRepositoryProvider = Provider((ref) => PostRepository());

// Stories provider
final storiesProvider = FutureProvider<List<StoryModel>>((ref) async {
  final repository = ref.read(postRepositoryProvider);
  return repository.fetchStories();
});

// Posts state notifier
class PostsNotifier extends StateNotifier<AsyncValue<List<PostModel>>> {
  final PostRepository _repository;
  int _currentPage = 0;
  bool _isLoadingMore = false;
  bool _hasMore = true;

  PostsNotifier(this._repository) : super(const AsyncValue.loading()) {
    loadInitialPosts();
  }

  Future<void> loadInitialPosts() async {
    state = const AsyncValue.loading();
    try {
      final posts = await _repository.fetchPosts(page: 0);
      _currentPage = 0;
      state = AsyncValue.data(posts);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> loadMorePosts() async {
    if (_isLoadingMore || !_hasMore) return;

    _isLoadingMore = true;
    try {
      final currentPosts = state.value ?? [];
      final newPosts = await _repository.fetchPosts(page: _currentPage + 1);

      if (newPosts.isEmpty) {
        _hasMore = false;
      } else {
        _currentPage++;
        state = AsyncValue.data([...currentPosts, ...newPosts]);
      }
    } catch (e) {
      // Keep current state on error
    } finally {
      _isLoadingMore = false;
    }
  }

  void toggleLike(String postId) {
    state.whenData((posts) {
      final updatedPosts = posts.map((post) {
        if (post.id == postId) {
          return post.copyWith(
            isLiked: !post.isLiked,
            likesCount: post.isLiked
                ? post.likesCount - 1
                : post.likesCount + 1,
          );
        }
        return post;
      }).toList();
      state = AsyncValue.data(updatedPosts);
    });
  }

  void toggleSave(String postId) {
    state.whenData((posts) {
      final updatedPosts = posts.map((post) {
        if (post.id == postId) {
          return post.copyWith(isSaved: !post.isSaved);
        }
        return post;
      }).toList();
      state = AsyncValue.data(updatedPosts);
    });
  }
}

final postsProvider =
    StateNotifierProvider<PostsNotifier, AsyncValue<List<PostModel>>>((ref) {
      final repository = ref.read(postRepositoryProvider);
      return PostsNotifier(repository);
    });

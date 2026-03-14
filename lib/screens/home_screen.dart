import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/post_provider.dart';
import '../widgets/story_avatar.dart';
import '../widgets/post_card.dart';
import '../widgets/shimmer_post.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 2000) {
      // Load more when 2 posts away from bottom (approx 2000px)
      ref.read(postsProvider.notifier).loadMorePosts();
    }
  }

  @override
  Widget build(BuildContext context) {
    final postsAsync = ref.watch(postsProvider);
    final storiesAsync = ref.watch(storiesProvider);

    return Scaffold(
      appBar: _buildAppBar(),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(postsProvider.notifier).loadInitialPosts();
        },
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // Stories section
            SliverToBoxAdapter(
              child: storiesAsync.when(
                data: (stories) => _buildStoriesSection(stories),
                loading: () => const SizedBox(height: 100),
                error: (Object err, StackTrace st) => const SizedBox.shrink(),
              ),
            ),

            const SliverToBoxAdapter(child: Divider(height: 1, thickness: 0.5)),

            // Posts section
            postsAsync.when(
              data: (posts) => SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  if (index < posts.length) {
                    return PostCard(post: posts[index]);
                  }
                  return const SizedBox.shrink();
                }, childCount: posts.length),
              ),
              loading: () => SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => const ShimmerPost(),
                  childCount: 3,
                ),
              ),
              error: (error, stack) => SliverToBoxAdapter(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32.0),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 48,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 16),
                        const Text('Failed to load posts'),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () {
                            ref.read(postsProvider.notifier).loadInitialPosts();
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            activeIcon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_outlined),
            activeIcon: Icon(Icons.add_box),
            label: 'Add',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_collection_outlined),
            activeIcon: Icon(Icons.video_collection),
            label: 'Reels',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Image.network(
        'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2a/Instagram_logo.svg/1280px-Instagram_logo.svg.png',
        height: 32,
        errorBuilder: (context, error, stackTrace) {
          return const Text(
            'Instagram',
            style: TextStyle(
              fontFamily: 'Billabong',
              fontSize: 28,
              color: Colors.black,
            ),
          );
        },
      ),
      actions: [
        IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
        IconButton(icon: const Icon(Icons.send_outlined), onPressed: () {}),
      ],
    );
  }

  Widget _buildStoriesSection(List stories) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: stories.length,
        itemBuilder: (context, index) {
          return StoryAvatar(story: stories[index]);
        },
      ),
    );
  }
}

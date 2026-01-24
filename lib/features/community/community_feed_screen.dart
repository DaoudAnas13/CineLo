import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/providers.dart';

class CommunityFeedScreen extends ConsumerStatefulWidget {
  const CommunityFeedScreen({super.key});

  @override
  ConsumerState<CommunityFeedScreen> createState() => _CommunityFeedScreenState();
}

class _CommunityFeedScreenState extends ConsumerState<CommunityFeedScreen> {
  final _contentController = TextEditingController();

  @override
  void dispose() {
    _contentController.dispose();
    super.dispose();
  }

  void _showAddPostDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add a Post'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _contentController,
                decoration: InputDecoration(
                  hintText: 'What\'s on your mind?',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                maxLines: 4,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => _createPost(context),
            child: const Text('Post'),
          ),
        ],
      ),
    );
  }

  Future<void> _createPost(BuildContext context) async {
    final content = _contentController.text.trim();

    if (content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter some content')),
      );
      return;
    }

    try {
      final result = await ref.read(createPostProvider(
        {'username': 'John Doe', 'content': content},
      ).future);

      if (mounted) {
        _contentController.clear();
        Navigator.pop(context);

        // Refresh the posts
        ref.refresh(communityPostsProvider);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Post created successfully!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error creating post: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final postsAsync = ref.watch(communityPostsProvider);
    final likedPosts = ref.watch(likedPostsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('CinéLo Community 🗣️')),
      body: postsAsync.when(
        data: (posts) => ListView.separated(
          itemCount: posts.length,
          separatorBuilder: (_, __) => const Divider(),
          itemBuilder: (context, index) {
            final post = posts[index];
            final postId = post['id'];
            final isLiked = likedPosts.contains(postId);

            return ListTile(
              leading: CircleAvatar(child: Text(post['username'][0])),
              title: Text(post['username']),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(post['content']),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => _toggleLike(post, isLiked),
                        child: Icon(
                          isLiked ? Icons.favorite : Icons.favorite_border,
                          size: 16,
                          color: isLiked ? Colors.red : Colors.grey,
                        ),
                      ),
                      Text(
                        " ${post['likes']}",
                        style: TextStyle(
                          color: isLiked ? Colors.red : Colors.grey,
                          fontWeight: isLiked ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  )
                ],
              ),
              trailing: PopupMenuButton(
                itemBuilder: (context) => [
                  PopupMenuItem(
                    child: const Row(
                      children: [
                        Icon(Icons.delete, color: Colors.red),
                        SizedBox(width: 8),
                        Text('Delete'),
                      ],
                    ),
                    onTap: () => _deletePost(post['id'] as String),
                  ),
                ],
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => const Center(child: Text("Error loading feed")),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddPostDialog,
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _toggleLike(Map<String, dynamic> post, bool isCurrentlyLiked) async {
    final postId = post['id'];
    final currentLikes = post['likes'] as int;
    final newLikes = isCurrentlyLiked ? currentLikes - 1 : currentLikes + 1;

    try {
      // Update local state immediately for better UX
      if (isCurrentlyLiked) {
        ref.read(likedPostsProvider.notifier).update((state) => {...state}..remove(postId));
      } else {
        ref.read(likedPostsProvider.notifier).update((state) => {...state, postId});
      }

      // Update likes in backend
      await ref.read(updatePostLikesProvider(
        {'postId': postId, 'likes': newLikes},
      ).future);

      // Refresh the posts to get updated data
      ref.refresh(communityPostsProvider);
    } catch (e) {
      // Revert local state on error
      if (isCurrentlyLiked) {
        ref.read(likedPostsProvider.notifier).update((state) => {...state, postId});
      } else {
        ref.read(likedPostsProvider.notifier).update((state) => {...state}..remove(postId));
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error updating like: $e')),
        );
      }
    }
  }

  Future<void> _deletePost(String postId) async {
    try {
      await ref.read(deletePostProvider(postId).future);
      
      if (mounted) {
        // Refresh the posts
        ref.refresh(communityPostsProvider);
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Post deleted successfully!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error deleting post: $e')),
        );
      }
    }
  }
}
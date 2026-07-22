import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:your_job/features/community/domain/models/community_post.dart';

/// State for the community feed.
class CommunityState {
  const CommunityState({
    this.posts = const [],
    this.comments = const {},
    this.isLoading = false,
    this.selectedCareer = 'Tous',
    this.searchQuery = '',
  });

  final List<CommunityPost> posts;
  final Map<String, List<CommunityComment>> comments;
  final bool isLoading;
  final String selectedCareer;
  final String searchQuery;

  List<CommunityPost> get filteredPosts {
    var filtered = posts;
    if (selectedCareer != 'Tous') {
      filtered = filtered.where((p) => p.careerTitle == selectedCareer).toList();
    }
    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      filtered = filtered.where((p) =>
        p.content.toLowerCase().contains(query) ||
        p.tags.any((t) => t.contains(query))
      ).toList();
    }
    return filtered;
  }

  List<String> get availableCareers {
    final careers = posts.map((p) => p.careerTitle).toSet().toList()..sort();
    return ['Tous', ...careers];
  }

  CommunityState copyWith({
    List<CommunityPost>? posts,
    Map<String, List<CommunityComment>>? comments,
    bool? isLoading,
    String? selectedCareer,
    String? searchQuery,
  }) {
    return CommunityState(
      posts: posts ?? this.posts,
      comments: comments ?? this.comments,
      isLoading: isLoading ?? this.isLoading,
      selectedCareer: selectedCareer ?? this.selectedCareer,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

/// Notifier managing community data.
class CommunityNotifier extends StateNotifier<CommunityState> {
  CommunityNotifier() : super(const CommunityState()) {
    _loadPosts();
  }

  Future<void> _loadPosts() async {
    state = state.copyWith(isLoading: true);

    // Simulate network load
    await Future.delayed(const Duration(milliseconds: 600));

    state = state.copyWith(
      posts: CommunitySampleData.posts,
      comments: CommunitySampleData.comments,
      isLoading: false,
    );
  }

  /// Toggle like on a post.
  void toggleLike(String postId) {
    final index = state.posts.indexWhere((p) => p.id == postId);
    if (index < 0) return;

    final post = state.posts[index];
    final updated = [
      ...state.posts.sublist(0, index),
      post.copyWith(
        isLiked: !post.isLiked,
        likes: post.isLiked ? post.likes - 1 : post.likes + 1,
      ),
      ...state.posts.sublist(index + 1),
    ];

    state = state.copyWith(posts: updated);
  }

  /// Add a comment to a post.
  void addComment(String postId, String content) {
    final comment = CommunityComment(
      id: 'c-${DateTime.now().millisecondsSinceEpoch}',
      postId: postId,
      authorName: 'Moi',
      authorAvatar: 'M',
      content: content,
      timestamp: DateTime.now(),
    );

    final updatedComments = Map<String, List<CommunityComment>>.from(state.comments);
    updatedComments.update(postId, (list) => [...list, comment], ifAbsent: () => [comment]);

    // Update comment count
    final postIndex = state.posts.indexWhere((p) => p.id == postId);
    if (postIndex >= 0) {
      final post = state.posts[postIndex];
      final updatedPosts = [
        ...state.posts.sublist(0, postIndex),
        post.copyWith(commentCount: post.commentCount + 1),
        ...state.posts.sublist(postIndex + 1),
      ];
      state = state.copyWith(comments: updatedComments, posts: updatedPosts);
    } else {
      state = state.copyWith(comments: updatedComments);
    }
  }

  /// Create a new post.
  Future<void> createPost({
    required String content,
    required String careerTitle,
    List<String>? tags,
  }) async {
    final post = CommunityPost(
      id: 'post-${DateTime.now().millisecondsSinceEpoch}',
      authorName: 'Moi',
      authorAvatar: 'M',
      careerTitle: careerTitle,
      content: content,
      timestamp: DateTime.now(),
      tags: tags ?? [],
    );

    state = state.copyWith(posts: [post, ...state.posts]);
  }

  /// Filter by career.
  void setCareerFilter(String career) {
    state = state.copyWith(selectedCareer: career);
  }

  /// Search posts.
  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }
}

final communityProvider =
    StateNotifierProvider<CommunityNotifier, CommunityState>(
  (ref) => CommunityNotifier(),
);
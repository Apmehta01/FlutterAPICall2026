
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../core/networks/PostState.dart';
import '../../domain/repo/PostRepository.dart';

class PostViewModel extends StateNotifier<PostState> {
  final PostRepository repo;

  PostViewModel(this.repo) : super(const PostState());

  Future<void> loadPosts() async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      final data = await repo.fetchPosts();
      state = state.copyWith(isLoading: false, posts: data);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
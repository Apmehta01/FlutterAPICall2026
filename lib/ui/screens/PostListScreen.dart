import 'package:demoapicall/data/model/post_model.dart';
import 'package:demoapicall/providers/PostProviders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostListScreen extends ConsumerStatefulWidget {
  const PostListScreen({super.key});

  @override
  ConsumerState<PostListScreen> createState() => _PostListScreenState();
}

class _PostListScreenState extends ConsumerState<PostListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(postViewModelProvider.notifier).loadPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(postViewModelProvider);
    debugPrint('PostListScreen -> build called');

    ref.listen(postViewModelProvider, (prev, next) {
      if (next.error != null && next.error != prev?.error) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.error!)));
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text('Post List')),
      body: RefreshIndicator(
        child:
            state.isLoading
                ? const Center(child: CircularProgressIndicator())
                : state.posts.isEmpty
                ? const Center(child: Text('No posts found'))
                : ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(12.0),
                  itemCount: state.posts.length,
                  itemBuilder: (context, index) {
                    final post = state.posts[index];
                    return loadUI(post);
                  },
                ),
        onRefresh: () => ref.read(postViewModelProvider.notifier).loadPosts(),
      ),
    );

   /* return Scaffold(
      backgroundColor: Colors.yellow,
      appBar: AppBar(title: const Text('HELLO')),
      body: const Center(
        child: Text(
          'IF YOU SEE THIS, UI IS WORKING ✅',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );*/
  }

  Widget loadUI(PostModel post) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.only(bottom: 10.0),
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.0)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.0),
                border: Border.all(width: 1),
              ),
              child: Text(
                '${post.id}',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                  ),
                  const SizedBox(height: 5),
                  Text(post.body, maxLines: 3, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'user ${post.userId}',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text('Clicked')));
                        },
                        child: Text('Action'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

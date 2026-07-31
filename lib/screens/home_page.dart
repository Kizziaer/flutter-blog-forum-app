import 'package:flutter/material.dart';
import 'package:blog_forum/services/auth_service.dart';
import 'package:blog_forum/screens/create_post_page.dart';
import 'package:blog_forum/services/post_service.dart';
import 'package:blog_forum/widgets/post_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final AuthService authService = AuthService();
  final PostService postService = PostService();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('ConnectHub'),
        actions: [
          IconButton(
            onPressed: () async {
              await authService.logout();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      body: FutureBuilder<List<Map<String, dynamic>>>(
  future: postService.getPosts(),
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (snapshot.hasError) {
      return Center(
        child: Text(snapshot.error.toString()),
      );
    }

    final posts = snapshot.data ?? [];

    if (posts.isEmpty) {
      return const Center(
        child: Text('No posts yet.'),
      );
    }

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];

        return PostCard(
          post: post,
          onRefresh: () {
            setState(() {});
          },
      );
      },
    );
  },
),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CreatePostPage(),
            ),
          );

          setState(() {});
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
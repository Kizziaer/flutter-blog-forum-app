import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:blog_forum/services/post_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:blog_forum/screens/create_post_page.dart';

class PostCard extends StatelessWidget {
  final Map<String, dynamic> post;
  final VoidCallback onRefresh;

  const PostCard({
    super.key,
    required this.post,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final createdAt = DateTime.parse(post['created_at']);
    final formattedDate =
        DateFormat('MMM d, yyyy • h:mm a').format(createdAt.toLocal());

        final currentUser = Supabase.instance.client.auth.currentUser;

        final isOwner = currentUser != null &&
          currentUser.id == post['user_id'];

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    post['title'] ?? '',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                if (isOwner)
                  PopupMenuButton<String>(
                    onSelected: (value) async {
                      if (value == 'edit') {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CreatePostPage(
                              post: post,
                            ),
                          ),
                        );

                        onRefresh();
                      }

                      if (value == 'delete') {
                        try {
                          await PostService().deletePost(post['id']);
                          onRefresh();
                        } catch (e) {
                          debugPrint(e.toString());
                        }
                      }
                    },
                    itemBuilder: (context) => const [
                      PopupMenuItem(
                        value: 'edit',
                        child: Text('Edit'),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: Text('Delete'),
                      ),
                    ],
                  ),
              ],
            ),

            const SizedBox(height: 12),

            Text(
              post['content'] ?? '',
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                const Icon(
                  Icons.access_time,
                  size: 16,
                  color: Colors.grey,
                ),
                const SizedBox(width: 6),
                Text(
                  formattedDate,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
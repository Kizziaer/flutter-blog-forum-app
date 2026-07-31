import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:image_picker/image_picker.dart';

class PostService {
  final SupabaseClient supabase = Supabase.instance.client;

  Future<int> createPost({
    required String title,
    required String content,
  }) async {
    final user = supabase.auth.currentUser;

    if (user == null) {
      throw Exception('User not logged in.');
    }

    final response = await supabase
        .from('posts')
        .insert({
          'title': title,
          'content': content,
          'user_id': user.id,
        })
        .select()
        .single();

    return response['id'] as int;
  }

  Future<List<Map<String, dynamic>>> getPosts() async {
    final response = await supabase
        .from('posts')
        .select()
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> deletePost(int postId) async {
    await supabase
       .from('posts')
       .delete()
       .eq('id', postId);
  }

  Future<void> updatePost({
    required int id,
    required String title,
    required String content,
  }) async {
    await supabase
        .from('posts')
        .update({
          'title': title,
          'content': content,
        })
        .eq('id', id);
  }

  Future<String> uploadImage(XFile image) async {
    final fileName =
        '${DateTime.now().millisecondsSinceEpoch}_${image.name}';

   await supabase.storage
       .from('post-images')
       .upload(fileName, File(image.path));

   return supabase.storage
       .from('post-images')
       .getPublicUrl(fileName);
  }

  Future<void> savePostImage({
    required int postId,
    required String imageUrl,
  }) async {
   await supabase.from('post_images').insert({
     'post_id': postId,
     'image_url': imageUrl,
   });
  }
}


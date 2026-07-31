import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:blog_forum/services/post_service.dart';

class CreatePostPage extends StatefulWidget {
  final Map<String, dynamic>? post;

  const CreatePostPage({
    super.key,
    this.post,
  });

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();

  final PostService postService = PostService();
  final ImagePicker picker = ImagePicker();
  List<XFile> selectedImages = [];


  Future<void> pickImages() async {
    final images = await picker.pickMultiImage();

    if (images.isNotEmpty) {
      setState(() {
        selectedImages = images;
      });
    }
  }

  @override
    void initState() {
    super.initState();

  if (widget.post != null) {
    titleController.text = widget.post!['title'];
    contentController.text = widget.post!['content'];
  }
}

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  Future<void> publishPost() async {
  try {
    if (widget.post == null) {
      final postId = await postService.createPost(
        title: titleController.text,
        content: contentController.text,
      );

      for (final image in selectedImages) {
        final imageUrl = await postService.uploadImage(image);

       await postService.savePostImage(
         postId: postId,
         imageUrl: imageUrl,
       );
     }
    } else {
      await postService.updatePost(
        id: widget.post!['id'],
        title: titleController.text,
        content: contentController.text,
      );
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.post == null
              ? 'Post published successfully!'
              : 'Post updated successfully!',
        ),
      ),
    );

    Navigator.pop(context);
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(e.toString()),
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.post == null ? 'Create Post' : 'Edit Post',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Post Title',
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: contentController,
              maxLines: 8,
              decoration: const InputDecoration(
                labelText: "What's on your mind?",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            OutlinedButton.icon(
              onPressed: pickImages,
              icon: const Icon(Icons.photo_library),
              label: const Text('Add Images'),
            ),

            const SizedBox(height: 16),

            if (selectedImages.isNotEmpty)
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: selectedImages.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          File(selectedImages[index].path),
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: publishPost,
                child: Text(
                  widget.post == null ? 'Publish' : 'Save Changes',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
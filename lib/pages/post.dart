import 'package:flutter/material.dart';

class Post extends StatefulWidget {
  @override
  State<Post> createState() => PostState();
}

class PostState extends State<Post> {
  final TextEditingController _postController = TextEditingController();
  int _wordCount = 0;
  final int _maxWords = 10;

  void _countWords(String text) {
    setState(() {
      _wordCount = text.trim().isEmpty
          ? 0
          : text.trim().split(RegExp(r"\s+")).length;
    });
  }

  void _submitPost() {
    if (_wordCount == 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Post cannot be empty!")));
      return;
    }

    if (_wordCount > _maxWords) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Limit exceeded! Only $_maxWords words allowed."),
        ),
      );
      return;
    }

    // TODO: Save post logic (API, Firebase, etc.)
    print("Post submitted: ${_postController.text}");

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Post submitted successfully ✅")),
    );

    _postController.clear();
    setState(() {
      _wordCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(title: const Text("Create Post")),

      // ✅ Post Body
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              child: TextField(
                controller: _postController,
                maxLines: null, // unlimited lines
                keyboardType: TextInputType.multiline,
                onChanged: _countWords,
                decoration: const InputDecoration(
                  labelText: "Write your post",
                  hintText: "Share your thoughts, quotes, or stories...",
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Word Counter
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                "$_wordCount / $_maxWords words",
                style: TextStyle(
                  color: _wordCount > _maxWords ? Colors.red : Colors.grey[700],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Post Button
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: _submitPost,
              icon: const Icon(Icons.send),
              label: const Text("Post"),
            ),
          ],
        ),
      ),
    );
  }
}

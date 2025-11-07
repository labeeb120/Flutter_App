import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/posts_provider.dart';
import '../../domain/entities/post.dart';

class PostsPage extends StatefulWidget {
  const PostsPage({Key? key}) : super(key: key);

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  final _titleCtrl = TextEditingController();
  final _bodyCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PostsProvider>(context, listen: false).loadPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<PostsProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Posts - Clean Arch Example')),
      body: prov.loading
          ? const Center(child: CircularProgressIndicator())
          : prov.error != null
              ? Center(child: Text('Error: ${prov.error}'))
              : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: prov.posts.length,
                        itemBuilder: (context, index) {
                          final Post p = prov.posts[index];
                          return ListTile(
                            title: Text(p.title),
                            subtitle: Text(p.body),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          TextField(controller: _titleCtrl, decoration: const InputDecoration(labelText: 'Title')),
                          TextField(controller: _bodyCtrl, decoration: const InputDecoration(labelText: 'Body')),
                          const SizedBox(height: 8),
                          ElevatedButton(
                              onPressed: prov.loading
                                  ? null
                                  : () {
                                      final title = _titleCtrl.text.trim();
                                      final body = _bodyCtrl.text.trim();
                                      if (title.isEmpty || body.isEmpty) return;
                                      final post = Post(id: 0, userId: 1, title: title, body: body);
                                      prov.addPost(post);
                                      _titleCtrl.clear();
                                      _bodyCtrl.clear();
                                    },
                              child: const Text('Create Post')),
                        ],
                      ),
                    )
                  ],
                ),
    );
  }
}

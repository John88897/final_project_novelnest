import 'package:final_project_novelnest/model/storySession.dart';
import 'package:final_project_novelnest/service/story_service.dart';
import 'package:final_project_novelnest/ui/widget/appButton.dart';
import 'package:final_project_novelnest/ui/widget/sectionTextView.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Endingscreen extends StatelessWidget {
  const new({super.key, required this.session});
  final StorySession session;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(session.story.title)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('The End', style: TextStyle(fontSize: 28)),
          const SizedBox(height: 16),
          Sectiontextview(text: session.currentSection.text),
          const SizedBox(height: 16),
          Text('You reached this ending in ${session.path.length}'),
          const SizedBox(height: 32),
          Appbutton(
            label: 'Read again',
            onPressed: () {
              StoryService().restart(session);
              context.pushReplacementNamed('/story', extra: session);
            },
          ),
          const SizedBox(height: 12),
          Appbutton(label: 'Back to library',isPrimary: false, onPressed: ()=> context.go('/library'))
        ],
      ),
    );
  }
}

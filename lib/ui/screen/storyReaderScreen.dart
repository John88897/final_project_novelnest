import 'package:final_project_novelnest/model/choiceSection.dart';
import 'package:final_project_novelnest/model/storySession.dart';
import 'package:final_project_novelnest/service/exceptions.dart';
import 'package:final_project_novelnest/service/story_service.dart';
import 'package:final_project_novelnest/ui/widget/appButton.dart';
import 'package:final_project_novelnest/ui/widget/messageView.dart';
import 'package:final_project_novelnest/ui/widget/sectionTextView.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Storyreaderscreen extends StatefulWidget {
  new({super.key, required this.session});
  final StorySession session;
  @override
  State<Storyreaderscreen> createState() => _StoryreaderscreenState();
}

class _StoryreaderscreenState extends State<Storyreaderscreen> {
  final StoryService storyService = StoryService();
  String? errorMessage;
  void chooseOption(int index) {
    try {
      storyService.choose(widget.session, index);
    } on ServiceException catch (e) {
      setState(() {
        errorMessage = e.message;
      });
      return;
    }
    if (widget.session.isComplete) {
      context.pushReplacement('/ending', extra: widget.session);
    } else {
      setState(() {});
    }
  }

  void showChoice() {
    final choices = widget.session.currentSection.choices;
    showModalBottomSheet(
      context: context,
      builder: (context) {
        final List<Widget> choiceButton = [];
        for (int i = 0; i < choices.length; i++) {
          choiceButton.add(
            Appbutton(
              label: choices[i].text,
              isPrimary: false,
              onPressed: () {
                Navigator.pop(context);
                chooseOption(i);
              },
            ),
          );
          choiceButton.add(const SizedBox(height: 12));
        }
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: choiceButton,
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = widget.session;
    if (errorMessage != null) {
      return Scaffold(
        appBar: AppBar(title: Text(session.story.title)),
        body: MessageView(
          icon: Icons.error_outline,
          message: errorMessage!,
          actionLabel: 'Back to the story',
          onAction: () {
            setState(() {
              errorMessage = null;
            });
          },
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(session.story.title),backgroundColor: const Color.fromARGB(255, 162, 196, 255),),
      body: ListView(padding: const EdgeInsets.all(24),
      children: [
        Text('Step ${session.path.length}'),
        const SizedBox(height: 12,),
        Sectiontextview(text: session.currentSection.text),
        const SizedBox(height: 32,),
        Appbutton(label: 'Make a choice', onPressed:  showChoice)
      ],),
    );
  }
}

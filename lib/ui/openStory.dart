import 'package:final_project_novelnest/appState.dart';
import 'package:final_project_novelnest/ui/screen/storyReaderScreen.dart';
import 'package:flutter/material.dart';
import 'package:final_project_novelnest/service/exceptions.dart';


void openStory(BuildContext context, AppState app, String storyId) {
  try {
    final session = app.readerService.resumeStory(app.reader, storyId);
    if (session.isComplete) app.storyService.restart(session);
    app.changed();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Storyreaderscreen(),
      ),
    );
  } on ServiceException catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
  }
}

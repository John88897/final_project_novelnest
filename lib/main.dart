import 'package:final_project_novelnest/model/library.dart';
import 'package:final_project_novelnest/service/library_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:final_project_novelnest/router.dart';
import './data/stories.dart';
import "./service/reader_service.dart";
import './model/reader.dart';
import './model/storySession.dart';


void main() {
  final stories = sampleStories();
  final libraryService = LibraryService(Library(stories));
  final ReaderService readerService = ReaderService(libraryService);
  final Reader reader = Reader("Sreyka");
  reader.saveSession(StorySession(stories[0]));
  reader.saveSession(StorySession(stories[1]));

  runApp(NovelNestApp(libraryService: libraryService, readerService: readerService, reader: reader,));
}

class NovelNestApp extends StatelessWidget {
  NovelNestApp({super.key, required this.libraryService, required this.readerService, required this.reader});
  final LibraryService libraryService;
  final ReaderService readerService;
  final Reader reader;

  @override
  Widget build(BuildContext context) {
    final router = createRoute(libraryService, readerService, reader);
    return MaterialApp.router(
      title: 'NovelNest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      routerConfig: router,
    );
  }
}

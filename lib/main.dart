import 'package:final_project_novelnest/service/library_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:final_project_novelnest/router.dart';

void main() {
  final libraryService = LibraryService(library);
  runApp(NovelNestApp(libraryService: libraryService));
}

class NovelNestApp extends StatelessWidget {
  NovelNestApp({super.key, required this.libraryService});
  final LibraryService libraryService;

  @override
  Widget build(BuildContext context) {
    final router = createRoute(libraryService);
    return MaterialApp.router(
      title: 'NovelNest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      routerConfig: router,
    );
  }
}

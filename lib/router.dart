import 'package:final_project_novelnest/model/storySection.dart';
import 'package:final_project_novelnest/model/storySession.dart';
import 'package:final_project_novelnest/service/library_service.dart';
import 'package:final_project_novelnest/service/reader_service.dart';
import 'package:final_project_novelnest/ui/screen/endingScreen.dart';
import 'package:final_project_novelnest/ui/screen/favoritesScreen.dart';
import 'package:final_project_novelnest/ui/screen/homeshell.dart';
import 'package:final_project_novelnest/ui/screen/libraryScreen.dart';
import 'package:final_project_novelnest/ui/screen/readingHistoryScreen.dart';
import 'package:final_project_novelnest/ui/screen/storyReaderScreen.dart';
import 'package:go_router/go_router.dart';
import './model/reader.dart';

GoRouter createRoute(LibraryService libraryService, ReaderService readerService, Reader reader) {
  return GoRouter(
    initialLocation: 'library',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            HomeShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/library',
                builder: (context, state) =>
                      Libraryscreen(libraryService: libraryService, readerService: readerService, reader: reader,),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/favorte',
                builder: (context, state) => Favoritesscreen(readerService: readerService, reader: reader,),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/history',
                builder: (context, state) => Readinghistoryscreen(reader: reader, readerService: readerService,),
              ),
            ],
          ),
        ],
      ),
      GoRoute(path: '/story', builder: (context, state) => Storyreaderscreen(session: state.extra as StorySession)),
      GoRoute(
        path: '/ending',
        builder: (context, state) =>
            Endingscreen(session: state.extra as StorySession),
      ),
    ],
  );
}

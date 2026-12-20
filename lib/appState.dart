import 'package:flutter/foundation.dart';
import 'package:final_project_novelnest/data/stories.dart';
import 'package:final_project_novelnest/model/library.dart';
import 'package:final_project_novelnest/model/reader.dart';
import 'package:final_project_novelnest/model/storySession.dart';
import 'package:final_project_novelnest/service/library_service.dart';
import 'package:final_project_novelnest/service/reader_service.dart';
import 'package:final_project_novelnest/service/story_service.dart';

/// Holds the reader and the services, created once for the whole app.
/// Screens listen to it and redraw when notifyListeners() is called.
class AppState extends ChangeNotifier {
  final Reader reader = Reader('Reader');
  final StoryService storyService = StoryService();

  // `late final` = created the first time it is used,
  // so readerService can use libraryService.
  late final LibraryService libraryService =
      LibraryService(Library(sampleStories()));
  late final ReaderService readerService = ReaderService(libraryService);

  bool isFavorite(String storyId) => reader.isFavorite(storyId);

  /// Adds the story to favorites, or removes it if it already is one.
  void toggleFavorite(String storyId) {
    if (reader.isFavorite(storyId)) {
      readerService.removeFavorite(reader, storyId);
    } else {
      readerService.addFavorite(reader, storyId);
    }
    notifyListeners();
  }

  /// Saves the session and redraws the screens.
  void saveProgress(StorySession session) {
    readerService.saveProgress(reader, session);
    notifyListeners();
  }

  /// Call after changing something that screens display.
  void changed() => notifyListeners();
}

import '../model/interactiveStory.dart';
import '../model/library.dart';
import 'exceptions.dart';
import '../model/storySection.dart';
import '../model/choice.dart';

/// US-1: browse and search interactive stories.
class LibraryService {
  final Library library;

  LibraryService(this.library);

  /// Returns all stories (empty query) or those whose title matches.
  List<InteractiveStory> search(String query) {
    if (query.trim().isEmpty) return library.stories;
    final q = query.trim().toLowerCase();
    return library.stories
        .where((s) => s.title.toLowerCase().contains(q))
        .toList();
  }

  /// Precondition: the story must exist in the library.
  InteractiveStory getStory(String storyId) {
    final story = library.findById(storyId);
    if (story == null) throw ServiceException('Story "$storyId" not found');
    return story;
  }
}

  InteractiveStory doorStory= InteractiveStory(
    id: 's1',
    title: 'The Door',
    startSectionId: 'start',
    sections: [
      StorySection(
        id: 'start',
        text: 'A door.',
        choices: const [Choice('Open it', 'good'), Choice('Walk away', 'bad')],
      ),
      StorySection(id: 'good', text: 'Treasure! The end.'),
      StorySection(id: 'bad', text: 'Boring. The end.'),
    ],
  );

    InteractiveStory harrypotter= InteractiveStory(
    id: 's2',
    title: 'Harry Potter',
    startSectionId: 'start',
    sections: [
      StorySection(
        id: 'start',
        text: 'A door.',
        choices: const [Choice('Open it', 'good'), Choice('Walk away', 'bad')],
      ),
      StorySection(id: 'good', text: 'Treasure! The end.'),
      StorySection(id: 'bad', text: 'Boring. The end.'),
    ],
  );

    InteractiveStory s2= InteractiveStory(
    id: 's3',
    title: 'The Door',
    startSectionId: 'start',
    sections: [
      StorySection(
        id: 'start',
        text: 'A door.',
        choices: const [Choice('Open it', 'good'), Choice('Walk away', 'bad')],
      ),
      StorySection(id: 'good', text: 'Treasure! The end.'),
      StorySection(id: 'bad', text: 'Boring. The end.'),
    ],
  );

    InteractiveStory s3= InteractiveStory(
    id: 's4',
    title: 'Call me by your name',
    startSectionId: 'start',
    sections: [
      StorySection(
        id: 'start',
        text: 'A door.',
        choices: const [Choice('Open it', 'good'), Choice('Walk away', 'bad')],
      ),
      StorySection(id: 'good', text: 'Treasure! The end.'),
      StorySection(id: 'bad', text: 'Boring. The end.'),
    ],
  );

  Library library = Library([doorStory, harrypotter, s2, s3]);


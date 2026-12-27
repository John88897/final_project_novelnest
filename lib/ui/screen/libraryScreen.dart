import 'package:final_project_novelnest/main.dart';
import 'package:final_project_novelnest/model/storySession.dart';
import 'package:final_project_novelnest/service/library_service.dart';
import 'package:final_project_novelnest/service/story_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import './../../model/interactiveStory.dart';
import './../../model/reader.dart';
import './../../service/reader_service.dart';

import '../widget/storyTile.dart';

const Color primaryBackgroundColor = Color.fromARGB(128, 244, 67, 54);

// widget structure
// LibraryListScreen
// ├── AppBar  (title: "NovelNest")
// ├──SearchBar (field: “Search title or author”)
// ├── Library (ListView)
// │   └── StoryTile  (repeated for each novel or story)
// │	 └──FavoriteButton
// ├──EmptyMessage ( “No novel found”, shown when nothing matches)
// └── AppBottomNavigation (Home, Favorites, History)

class Libraryscreen extends StatefulWidget {
  const Libraryscreen({
    super.key,
    required this.libraryService,
    required this.reader,
    required this.readerService,
  });

  final LibraryService libraryService;
  final Reader reader;
  final ReaderService readerService;

  @override
  State<Libraryscreen> createState() => _LibraryscreenState();
}

class _LibraryscreenState extends State<Libraryscreen> {
  String storyId = "";

  void onHeartTapped(bool isFavorite, String storyId) {
    setState(() {
      if (isFavorite) {
        widget.readerService.removeFavorite(widget.reader, storyId);
      } else {
        widget.readerService.addFavorite(widget.reader, storyId);
      }
    });
  }

  void tapToReadStory(String storyId) {
    final StorySession session = widget.readerService.resumeStory(
      widget.reader,
      storyId,
    );
    if (session.isComplete) {
      StoryService().restart(session);
    }
    context.push('/story', extra: session);
  }

  @override
  void initState() {
    super.initState();
    widget.readerService.addListener(_refresh);
  }

  void _refresh() {
    setState(() {});
  }

  @override
  void dispose() {
    widget.readerService.removeListener(_refresh);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListView(
        children: [
          SearchAnchor(
            builder: (context, controller) => SearchBar(
              controller: controller,
              leading: Icon(Icons.search),

              hintText: "Harry Potter",

              backgroundColor: WidgetStateProperty.all(
                Color.fromARGB(255, 255, 230, 230),
              ),

              onTap: () {
                if (!controller.isOpen) {
                  controller.openView();
                }
              },
              onChanged: (_) {
                if (!controller.isOpen) {
                  controller.openView();
                }
              },
            ),

            suggestionsBuilder: (context, controller) {
              final results = widget.libraryService.search(controller.text);
              if (results.isEmpty) {
                return [
                  const ListTile(
                    leading: Icon(Icons.search_off, color: Colors.grey),
                    title: Text(
                      'No novel found',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ];
              }
              return results
                  .map(
                    (result) => ListTile(
                      leading: Icon(Icons.book),
                      title: Text(result.title),

                      onTap: () {
                        controller.closeView(result.title);
                        setState(() {
                          storyId = result.id;
                          final session = widget.readerService.resumeStory(
                            widget.reader,
                            storyId,
                          );
                          context.push("/story", extra: session);
                        });
                      },
                    ),
                  )
                  .toList();
            },
          ),

          SizedBox(height: 20),

          GridView.builder(
            shrinkWrap: true,

            physics: const NeverScrollableScrollPhysics(),

            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 5,
              mainAxisSpacing: 8,
              childAspectRatio: 0.8,
            ),
            itemCount: widget.libraryService.library.stories.length,
            itemBuilder: (context, index) {
              final story = widget.libraryService.library.stories[index];
              final isFavorite = widget.reader.favoriteStoryIds.contains(
                story.id,
              );
              return StoryTile(
                story: story,
                isFavorite: isFavorite,
                onToggleFavorite: () {
                  onHeartTapped(isFavorite, story.id);
                },
                onTap: () {
                  tapToReadStory(story.id);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

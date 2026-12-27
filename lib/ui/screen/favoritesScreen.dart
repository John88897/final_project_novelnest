import 'package:final_project_novelnest/service/story_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../service/reader_service.dart';
import './../../model/reader.dart';

import './../widget/storyTile.dart';

class Favoritesscreen extends StatefulWidget {
  Favoritesscreen({
    super.key,
    required this.readerService,
    required this.reader,
  });

  final ReaderService readerService;
  final Reader reader;

  @override
  State<Favoritesscreen> createState() => _FavoritesscreenState();
}

class _FavoritesscreenState extends State<Favoritesscreen> {
  void onHeartTapped(String storyId) {
    setState(() {
      widget.readerService.removeFavorite(widget.reader, storyId);
    });
  }

  void tapToReadStory(String storyId) {
    final session = widget.readerService.resumeStory(widget.reader, storyId);
    if (session.isComplete) {
      StoryService().restart(session);
    }
    context.push("/story", extra: session);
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
    String storyId;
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
              final results = widget.readerService.libraryService.search(
                controller.text,
              );

              final favoriteResult = results
                  .where(
                    (results) =>
                        widget.reader.favoriteStoryIds.contains(results.id),
                  )
                  .toList();

              return favoriteResult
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


          widget.reader.favoriteStoryIds.isEmpty
              ? const Padding(
                  padding: EdgeInsets.only(top: 80),
                  child: Center(
                    child: Column(
                      children: [
                        Icon(
                          Icons.favorite_border,
                          size: 64,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'No favorite yet',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                )
              : GridView.builder(
                  shrinkWrap: true,

                  physics: const NeverScrollableScrollPhysics(),

                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.8,
                  ),
                  itemCount: widget.reader.favoriteStoryIds.length,
                  itemBuilder: (context, index) {
                    final story = widget
                        .readerService
                        .libraryService
                        .library
                        .stories
                        .where(
                          (story) =>
                              widget.reader.favoriteStoryIds.contains(story.id),
                        )
                        .toList();
                    final favoriteStory = story[index];
                    return StoryTile(
                      story: favoriteStory,
                      isFavorite: true,
                      onToggleFavorite: () {
                        onHeartTapped(favoriteStory.id);
                      },
                      onTap: () {
                        tapToReadStory(favoriteStory.id);
                      },
                    );
                  },
                ),
        ],
      ),
    );
  }
}

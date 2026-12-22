import 'package:flutter/material.dart';

import './../../model/interactiveStory.dart';
import './favoriteButton.dart';

class StoryTile extends StatelessWidget {
  const StoryTile({super.key, required this.story, required this.isFavorite, required this.onToggleFavorite});

  final InteractiveStory story;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(146, 255, 239, 212),
      child: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 242, 203),
              ),
              child: Center(child: Text("Picture of the story")),
            ),
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      story.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  FavoriteButton(isFavorite: isFavorite, onToggleFavorite: onToggleFavorite),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

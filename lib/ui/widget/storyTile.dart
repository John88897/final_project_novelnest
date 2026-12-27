import 'package:final_project_novelnest/model/storySession.dart';
import 'package:flutter/material.dart';

import './../../model/interactiveStory.dart';
import './favoriteButton.dart';

import 'package:go_router/go_router.dart';

class StoryTile extends StatelessWidget {
  const StoryTile({super.key, required this.story, required this.isFavorite, required this.onToggleFavorite, required this.onTap,});

  final InteractiveStory story;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: const Color.fromARGB(146, 255, 239, 212),
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                child: Image.asset(
                  story.imagePath,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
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
      ),
    );
  }
}

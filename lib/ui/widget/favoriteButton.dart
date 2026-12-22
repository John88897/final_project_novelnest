import 'package:flutter/material.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.isFavorite, required this.onToggleFavorite});

  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed : onToggleFavorite,
      icon: Icon(isFavorite? Icons.favorite : Icons.favorite_border,),
      color: isFavorite? Colors.red : Colors.blueGrey,
    );
  }
}
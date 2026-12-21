import 'package:flutter/material.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.isFavorite});

  final bool isFavorite;

  @override
  Widget build(BuildContext context) {
    return Icon(
      isFavorite? Icons.favorite : Icons.favorite_border,
      color: isFavorite? Colors.red : Colors.blueGrey,
    );
  }
}
// ignore: duplicate_ignore
// ignore: file_names
// ignore_for_file: file_names

import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/core/theme/app_colors.dart';

class FavoriteButton extends StatefulWidget {
  const FavoriteButton({super.key});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        setState(() {
          isFavorite = !isFavorite;
        });
      },
      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border_rounded,
        color: isFavorite ? AppColors.red : AppColors.grey,
      ),
    );
  }
}

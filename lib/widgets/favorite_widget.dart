import 'package:material_ui/material_ui.dart';

class FavoriteIconWidget extends StatefulWidget {
  final bool isFavorite;

  const FavoriteIconWidget({super.key, required this.isFavorite});

  @override
  State<FavoriteIconWidget> createState() => _FavoriteIconWidgetState();
}

class _FavoriteIconWidgetState extends State<FavoriteIconWidget> {
  late bool _isFavorited = true;

  @override
  void _toggleFavorite() {
    setState(() {
      if (_isFavorited) {
        _isFavorited = false;
      } else {
        _isFavorited = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: _toggleFavorite,
          icon: _isFavorited
              ? Icon(Icons.favorite)
              : Icon(Icons.favorite_border),
          color: Colors.red,
        ),
      ],
    );
  }
}

class FavoriteTextWidget extends StatefulWidget {
  final int favoriteCount;

  const FavoriteTextWidget({super.key, required this.favoriteCount});

  @override
  State<FavoriteTextWidget> createState() => _FavoriteTextWidgetState();
}

class _FavoriteTextWidgetState extends State<FavoriteTextWidget> {
  late int _favoriteCount = 41;

  @override
  Widget build(BuildContext context) {
    return Text('$_favoriteCount');
  }
}

import 'package:material_ui/material_ui.dart';

class FavoriteWidget extends StatefulWidget {
  final bool isFavorite;
  final int favoriteCount;

  const FavoriteWidget({
    super.key,
    required this.favoriteCount,
    required this.isFavorite,
  });

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  late bool _isFavorited = true;
  late int _favoriteCount = 41;

  @override
  void initState() {
    super.initState();
    _isFavorited = widget.isFavorite;
    _favoriteCount = widget.favoriteCount;
  }

  @override
  void didUpdateWidget(covariant FavoriteWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isFavorite != widget.isFavorite) {
      _isFavorited = widget.isFavorite;
    }
    if (oldWidget.favoriteCount != widget.favoriteCount) {
      _favoriteCount = widget.favoriteCount;
    }
  }

  void _toggleFavorite() {
    setState(() {
      if (_isFavorited) {
        _isFavorited = false;
        _favoriteCount -= 1;
      } else {
        _isFavorited = true;
        _favoriteCount += 1;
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
        Text('$_favoriteCount'),
      ],
    );
  }
}

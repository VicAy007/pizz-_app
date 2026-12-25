import 'package:material_ui/material_ui.dart';

class FavoriteWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  final bool _isFavorited = true;
  final int _favoriteCount = 41;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          _isFavorited ? Icons.favorite : Icons.favorite_border,
          color: Colors.red,
        ),
        Text('$_favoriteCount'),
      ],
    );
  }
}

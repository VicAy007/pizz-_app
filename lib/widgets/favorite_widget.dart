import 'package:material_ui/material_ui.dart';
import 'package:pizza_resto/provider/favorite_change_notifier.dart';
import 'package:provider/provider.dart';

class FavoriteIconWidget extends StatefulWidget {
  const FavoriteIconWidget({super.key});

  @override
  State<FavoriteIconWidget> createState() => _FavoriteIconWidgetState();
}

class _FavoriteIconWidgetState extends State<FavoriteIconWidget> {
  bool _isFavorited = true;

  void _toggleFavorite(FavoritechangeNotifier notifier) {
    setState(() {
      if (_isFavorited) {
        _isFavorited = false;
      } else {
        _isFavorited = true;
      }

      notifier.isFavorited = _isFavorited;
    });
  }

  @override
  Widget build(BuildContext context) {
    FavoritechangeNotifier notifier = Provider.of<FavoritechangeNotifier>(
      context,
    );
    _isFavorited = notifier.isFavorited;
    return IconButton(
      onPressed: () => _toggleFavorite(notifier),
      icon: _isFavorited ? Icon(Icons.favorite) : Icon(Icons.favorite_border),
      color: Colors.red,
    );
  }
}

class FavoriteTextWidget extends StatefulWidget {
  const FavoriteTextWidget({super.key});

  @override
  State<FavoriteTextWidget> createState() => _FavoriteTextWidgetState();
}

class _FavoriteTextWidgetState extends State<FavoriteTextWidget> {
  @override
  Widget build(BuildContext context) {
    return Consumer<FavoritechangeNotifier>(
      builder: (context, notifier, _) =>
          Text(notifier.favoriteCount.toString()),
    );
  }
}

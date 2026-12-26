import 'package:material_ui/material_ui.dart';
import 'package:pizza_resto/screens/recipe_list_screen.dart';
import 'package:pizza_resto/screens/recipe_screen.dart';
import 'package:pizza_resto/models/recipe.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (context) => RecipeListScreen());
      case '/recipe':
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              RecipeScreen(recipe: settings.arguments as Recipe),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            animation = CurvedAnimation(curve: Curves.ease, parent: animation);
            return FadeTransition(opacity: animation, child: child);
          },
        );

      default:
        return MaterialPageRoute(
          builder: ((context) => Scaffold(
            appBar: AppBar(title: Text('Error'), centerTitle: true),
            body: Center(child: Text('Page not found')),
          )),
        );
    }
  }
}

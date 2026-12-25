import 'package:material_ui/material_ui.dart';
import 'package:pizza_resto/models/recipe.dart';
import 'package:pizza_resto/widgets/recipe_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: RecipeScreen(
        recipe: Recipe(
          'Pizza Facile',
          'Victor Emmanuel AYA',
          'assets/bg_image.jpg',
          '1. Préparer la pâte à pizza et la laisser lever jusqu\'à ce qu\'elle double de volume.\n\n'
              '2. Étaler la pâte finement sur un plan fariné puis garnir de sauce tomate et de mozzarella.\n\n'
              '3. Enfourner à four très chaud (environ 250 °C) pendant 10 à 12 minutes jusqu\'à ce que les bords soient dorés."',
          false,
          50,
        ),
      ),
    );
  }
}

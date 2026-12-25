import 'package:material_ui/material_ui.dart';
import 'package:pizza_resto/models/recipe.dart';
import 'package:pizza_resto/widgets/recipe_item_widget.dart';

class RecipeListScreen extends StatefulWidget {
  const RecipeListScreen({super.key});

  @override
  State<RecipeListScreen> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {
  final List<Recipe> recipes = [
    Recipe(
      'Pizza facile',
      'Par Victor Emmanuel AYA',
      'assets/bg_image.jpg',
      "1. Diviser la pâte en pâtons et abaisser chacun en un disque d'environ 25 cm de diamètre.\n\n 2. Garnir seulement la moitié du disque avec ricotta, jambon, mozzarella et poivre.\n\n 3. Replier l'autre moitié par-dessus, souder les bords et cuire 12 à 15 minutes à 230 °C.",
      true,
      50,
    ),

    Recipe(
      'Pizza moyenne',
      'Par Chef. Robberts',
      'assets/bg_image1.jpg',
      "1. Préparer la pâte à pizza et la laisser lever jusqu'à ce qu'elle double de volume.\n\n 2. Étaler finement la pâte, napper de sauce tomate puis ajouter la mozzarella et quelques feuilles de basilic.\n\n 3. Enfourner à four très chaud (environ 250 °C) pendant 8 à 10 minutes jusqu'à ce que le fromage bouillonne et que les bords soient dorés.",
      false,
      34,
    ),
    Recipe(
      'Pizza Américaine',
      'By Oral Messi',
      'assets/pizza.jpg',
      "1. Étaler la pâte sur une plaque huilée et répartir une fine couche de crème ou de sauce tomate.\n\n 2. Disposer en couches équilibrées la mozzarella, le gorgonzola, le parmesan râpé et le chèvre.\n\n 3. Cuire 10 à 12 minutes à 240 °C jusqu'à obtenir une croûte croustillante et un cœur fondant.",
      true,
      40,
    ),
    Recipe(
      'Pizza Large',
      'Par Cyril Lignac',
      'assets/pizza3.jpg',
      "1. Diviser la pâte en pâtons et abaisser chacun en un disque d'environ 25 cm de diamètre.\n\n 2. Garnir seulement la moitié du disque avec ricotta, jambon, mozzarella et poivre.\n\n 3. Replier l'autre moitié par-dessus, souder les bords et cuire 12 à 15 minutes à 230 °C.",
      true,
      50,
    ),

    Recipe(
      'Crêpe au chocolat',
      'Par Chef Cyril Hanouna',
      'assets/bg_crepe.jpg',
      "1. Diviser la pâte en pâtons et abaisser chacun en un disque d'environ 25 cm de diamètre.\n\n 2. Garnir seulement la moitié du disque avec ricotta, jambon, mozzarella et poivre.\n\n 3. Replier l'autre moitié par-dessus, souder les bords et cuire 12 à 15 minutes à 230 °C.",
      false,
      37,
    ),
    Recipe(
      'Poulet',
      'Par Babin Divesse',
      'assets/bg_poulet.jpg',
      "1. Diviser la pâte en pâtons et abaisser chacun en un disque d'environ 25 cm de diamètre.\n\n 2. Garnir seulement la moitié du disque avec ricotta, jambon, mozzarella et poivre.\n\n 3. Replier l'autre moitié par-dessus, souder les bords et cuire 12 à 15 minutes à 230 °C.",
      false,
      37,
    ),
    Recipe(
      'Haricots verts',
      'Par Leine Colombe',
      'assets/bg_haricot.jpg',
      "1. Diviser la pâte en pâtons et abaisser chacun en un disque d'environ 25 cm de diamètre.\n\n 2. Garnir seulement la moitié du disque avec ricotta, jambon, mozzarella et poivre.\n\n 3. Replier l'autre moitié par-dessus, souder les bords et cuire 12 à 15 minutes à 230 °C.",
      false,
      37,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    Widget buildDismissBackground({required Alignment alignment}) {
      return Container(
        alignment: alignment,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade600,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete, color: Colors.white, size: 28),
      );
    }

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Mes recettes'),
        animateColor: true,
      ),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return Dismissible(
            key: ValueKey(recipe.title), // idéalement recipe.id si disponible
            direction: DismissDirection.horizontal, // swipe gauche ET droite
            background: buildDismissBackground(alignment: Alignment.centerLeft),
            secondaryBackground: buildDismissBackground(
              alignment: Alignment.centerRight,
            ),
            onDismissed: (direction) {
              final Recipe removedRecipe = recipes[index];
              final removedIndex = index;

              setState(() {
                recipes.removeAt(removedIndex);
              });

              final messenger = ScaffoldMessenger.of(context);
              messenger.clearSnackBars();
              messenger.showSnackBar(
                SnackBar(
                  content: Text('${removedRecipe.title} supprimé(e)'),
                  action: SnackBarAction(
                    label: 'Annuler',
                    onPressed: () {
                      if (!mounted) return;
                      setState(() {
                        final insertIndex = removedIndex.clamp(
                          0,
                          recipes.length,
                        );
                        recipes.insert(insertIndex, removedRecipe);
                      });
                    },
                  ),
                ),
              );
            },
            child: RecipeItemWidget(recipe: recipe),
          );
        },
      ),
    );
  }
}

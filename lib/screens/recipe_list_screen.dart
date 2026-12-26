import 'package:material_ui/material_ui.dart';
import 'package:pizza_resto/data/recipe_data_base.dart';
import 'package:pizza_resto/models/recipe.dart';
import 'package:pizza_resto/widgets/recipe_item_widget.dart';

class RecipeListScreen extends StatefulWidget {
  const RecipeListScreen({super.key});

  @override
  State<RecipeListScreen> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {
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
      appBar: AppBar(centerTitle: true, title: Text('Mes recettes')),
      body: FutureBuilder<List<Recipe>>(
        future: RecipeDataBase.instance.recipes(),
        builder: (BuildContext context, AsyncSnapshot<List<Recipe>> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          }

          final List<Recipe>? recipes = snapshot.data;
          if (recipes == null || recipes.isEmpty) {
            return const Center(child: Text('No data'));
          }

          return ListView.builder(
            itemCount: recipes.length,
            itemBuilder: (context, index) {
              final recipe = recipes[index];
              return Dismissible(
                key: ValueKey(
                  recipe.title,
                ), // idéalement recipe.id si disponible
                direction: DismissDirection.horizontal,
                background: buildDismissBackground(
                  alignment: Alignment.centerLeft,
                ),
                secondaryBackground: buildDismissBackground(
                  alignment: Alignment.centerRight,
                ),
                onDismissed: (direction) async {
                  setState(() {
                    RecipeDataBase.instance.deleteRecipe(recipe.title);
                  });

                  // À adapter selon ta méthode DAO/DB (ex. deleteRecipe(removedRecipe.title))

                  if (!context.mounted) return;
                  final messenger = ScaffoldMessenger.of(context);
                  messenger.clearSnackBars();
                  messenger.showSnackBar(
                    SnackBar(content: Text('${recipe.title} supprimé(e)')),
                  );
                },
                child: RecipeItemWidget(recipe: recipe),
              );
            },
          );
        },
      ),
    );
  }
}

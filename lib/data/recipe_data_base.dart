import 'package:path/path.dart';
import 'package:pizza_resto/models/recipe.dart';
import 'package:sqflite/sqflite.dart';

class RecipeDataBase {
  RecipeDataBase._();

  static final RecipeDataBase instance = RecipeDataBase._();
  static Database? _database;
  Future<Database> get database async {
    final Database? existingDb = _database;
    if (existingDb != null) return existingDb;

    final Database createdDb = await _initDB();
    _database = createdDb;
    return createdDb;
  }

  Future<Database> _initDB() async {
    final String dbPath = join(await getDatabasesPath(), 'recipe_database.db');
    return openDatabase(
      dbPath,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute(
          'CREATE TABLE recipe('
          'title TEXT PRIMARY KEY, '
          'user TEXT, '
          'imageUrl TEXT, '
          'description TEXT, '
          'isFavorite INTEGER, '
          'favoriteCount INTEGER'
          ')',
        );
      },
    );
  }

  Future<void> insertRecipe(Recipe recipe) async {
    final Database db = await database;

    await db.insert(
      'recipe',
      recipe.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateRecipe(Recipe recipe) async {
    final Database db = await database;
    await db.update(
      'recipe',
      recipe.toMap(),
      where: 'title= ?',
      whereArgs: [recipe.title],
    );
  }

  Future<void> deleteRecipe(String title) async {
    final Database db = await database;
    db.delete('recipe', where: "title = ?", whereArgs: [title]);
  }

  Future<List<Recipe>> recipes() async {
    final Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query('recipe');
    List<Recipe> recipes = List.generate(maps.length, (i) {
      return Recipe.fromMap(maps[i]);
    });
    if (recipes.isEmpty) {
      for (Recipe recipe in defaultRecipes) {
        insertRecipe(recipe);
      }

      recipes = defaultRecipes;
    }

    return recipes;
  }

  final List<Recipe> defaultRecipes = [
    Recipe(
      'Pizza facile',
      'Par Victor Emmanuel AYA',
      'assets/bg_image.jpg',
      "1. Diviser la pâte en pâtons et abaisser chacun en un disque d'environ 25 cm de diamètre.\n\n 2. Garnir seulement la moitié du disque avec ricotta, jambon, mozzarella et poivre.\n\n 3. Replier l'autre moitié par-dessus, souder les bords et cuire 12 à 15 minutes à 230 °C.",
      true,
      66,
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
}

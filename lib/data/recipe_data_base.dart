import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class RecipeDataBase {
  RecipeDataBase._();

  static final RecipeDataBase instance = RecipeDataBase._();
  static Database? _database;

  Future<Database> get database async {
    final Database? existingDb = _database;
    if (existingDb != null) {
      return existingDb;
    }

    final Database createdDb = await initDB();
    _database = createdDb;
    return createdDb;
  }

  Future<Database> initDB() async {
    WidgetsFlutterBinding.ensureInitialized();
    return await openDatabase(
      join(await getDatabasesPath(), 'recipe_database.db'),
      onCreate: (db, version) {
        return db.execute(
          "CREATE TABLE recipe(title TEXT PRIMARY KEY, user TEXT, imageUrl TEXT, description TEXT, isFavorite INTEGER, favoriteCount INTEGER)",
        );
      },
      version: 1,
    );
  }
}

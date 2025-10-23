import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static Database? _db;
  static final DatabaseService instance = DatabaseService._constructor();
  final String _productsTableName = 'products';
  final String _filtersTableName = 'filters';
  final String _plansTableName = 'plans';

  final String indexName = 'productIndex';
  final String isLikedName = 'isLiked';
  final String inCartName = 'inCart';

  final String selectedPlansName = 'selectedPlan';

  final String kindName = 'kind';
  final String roomsNumName = 'roomsNum';
  final String paymentName = 'payment';
  final String statusName = 'status';

  DatabaseService._constructor();

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await getDatabase();
    return _db!;
  }

  Future<Database> getDatabase() async {
    final databaseDirPath = await getDatabasesPath();
    final databasePath = join(databaseDirPath, 'master_db.db');
    final database = await openDatabase(
      databasePath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
CREATE TABLE $_productsTableName (
id  INTEGER PRIMARY KEY,
$indexName INTEGER,
$isLikedName INTEGER,
$inCartName INTEGER
)
''');

        await db.execute('''
CREATE TABLE $_plansTableName (
id INTEGER PRIMARY KEY,
$selectedPlansName TEXT
)
''');

        await db.execute('''
CREATE TABLE $_filtersTableName (
id INTEGER PRIMARY KEY,
$kindName TEXT,
$roomsNumName TEXT,
$paymentName TEXT,
$statusName TEXT
)
''');
      },
    );
    return database;
  }

  //Products:

  //when adding a new product for the first time it is not liked nor added to the cart
  Future<void> addProduct(int index) async {
    final db = await database;
    await db.insert(_productsTableName, {
      indexName: index,
      isLikedName: 0,
      inCartName: 0,
    });
  }

  // updating isLiked property or inCart property at that specific index
  Future<void> updateProductState(int index, String key, int newValue) async {
    final db = await database;
    await db.update(
      _productsTableName,
      {key: newValue},
      where: '$indexName = ?',
      whereArgs: [index],
    );
  }

  // getting all products in the database
  Future<List<Map<String, dynamic>>> getProductsState() async {
    final db = await database;
    return await db.query(_productsTableName);
  }

  // deleting all products in the database.
  // the user can't use it. it's made to be used during development.
  Future<void> deleteProduct() async {
    final db = await database;
    await db.delete(_productsTableName);
  }

  //Plans:

  // adding plan name to the list of favourite plans
  Future<void> addPlan(String planName) async {
    final db = await database;
    await db.insert(_plansTableName, {selectedPlansName: planName});
  }

  // deleting the plan from the list of favourite plans
  Future<void> deletePlan(String planName) async {
    final db = await database;
    await db.delete(
      _plansTableName,
      where: '$selectedPlansName = ?',
      whereArgs: [planName],
    );
  }

  // getting the list of favourite plans
  Future<List<Map<String, dynamic>>> getPlans() async {
    final db = await database;
    return await db.query(_plansTableName);
  }

  //Filters:

  // adding filters to the database is used once when the program runs for the first time.
  //user can't use it.
  Future<void> addFilters(
    String kind,
    String roomsNum,
    String payment,
    String status,
  ) async {
    final db = await database;
    await db.insert(_filtersTableName, {
      kindName: kind,
      roomsNumName: roomsNum,
      paymentName: payment,
      statusName: status,
    });
  }

  // changing the filterName at that specific key
  Future<void> updateFilters(String key, String filterName) async {
    final db = await database;
    await db.update(_filtersTableName, {
      key: filterName,
    }, where: 'id = 1'); //this table will only have one row
  }

  // getting all filters.
  Future<List<Map<String, dynamic>>> getFilters() async {
    final db = await database;
    return await db.query(_filtersTableName);
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:it_legend_task/constants.dart';
import 'package:it_legend_task/services/database_service.dart';

class ProductsCubit extends Cubit<List<Map<String, dynamic>>> {
  final DatabaseService db;
  final String indexName = 'productIndex';

  ProductsCubit(this.db) : super([]);

  Future<void> loadProductsState() async {
    // deleting the database was used during development
    // await db.deleteProduct();

    final data = await db.getProductsState();

    if (data.isEmpty) {
      // app is running for the first time
      await addInitialProducts();
      final newData = await db.getProductsState();
      emit(newData);
      return;
    } else {
      // not the first time for the app to run but we want to check if adCardsList has new items to add
      List<int> notFoundItems = [];
      for (int i = 0; i < adCardsList.length; i++) {
        final found = data.any((item) => item[indexName] == i);
        if (!found) {
          notFoundItems.add(i);
        }
      }
      if (notFoundItems.isNotEmpty) {
        for (int i = 0; i < notFoundItems.length; i++) {
          await db.addProduct(notFoundItems[i]);
        }
        final newItems = await db.getProductsState();
        emit(newItems);
      } else {
        // not the first time for the app and no new items in adCardsList
        emit(data);
      }
    }
  }

  Future<void> addInitialProducts() async {
    //adding all items in adCardsList to the database
    for (int i = 0; i < adCardsList.length; i++) {
      await db.addProduct(i);
    }
  }

  Future<void> addProductsState(int index) async {
    // adding items to the database
    await db.addProduct(index);
    await loadProductsState();
  }

  Future<void> updateProductsState(int index, String key, bool newValue) async {
    //changing the state of isLiked or inCart properties according to the key
    await db.updateProductState(index, key, newValue ? 1 : 0);
    await loadProductsState();
  }

  Future<void> deleteProducts() async {
    //delete all data in the database the user can't use it. It is used during development
    await db.deleteProduct();
  }
}

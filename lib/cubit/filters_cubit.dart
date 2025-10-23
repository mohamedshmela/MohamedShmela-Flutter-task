import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:it_legend_task/services/database_service.dart';

const kindName = 'kind';
const roomsNumName = 'roomsNum';
const paymentName = 'payment';
const statusName = 'status';

const all = 'الكل';
const fiveRooms = '5 غرف+';
const cash = 'كاش';
const done = 'جاهز';

const Map<String, String> defaultFilters = {
  kindName: all,
  roomsNumName: fiveRooms,
  paymentName: cash,
  statusName: done,
};

class FiltersCubit extends Cubit<List<Map<String, dynamic>>> {
  final DatabaseService db;

  FiltersCubit(this.db) : super([]);

  //loading the filters from the database
  // if the app runs for the first time use the default filters
  Future<void> loadFilters() async {
    final data = await db.getFilters();
    if (data.isEmpty) {
      // first time to use the app
      await db.addFilters(
        defaultFilters['kind']!,
        defaultFilters['roomsNum']!,
        defaultFilters['payment']!,
        defaultFilters['status']!,
      );
      final newData = await db.getFilters();
      emit(newData);
    }
    emit(data);
  }

  // changing the value for that key with the new filterName
  Future<void> updateFilter(String key, String filterName) async {
    await db.updateFilters(key, filterName);
    await loadFilters();
  }
}

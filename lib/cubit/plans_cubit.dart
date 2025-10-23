import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:it_legend_task/services/database_service.dart';

class PlansCubit extends Cubit<List<Map<String, dynamic>>> {
  final DatabaseService db;

  PlansCubit(this.db) : super([]);

  //loading plans saved in the database
  Future<void> loadPlans() async {
    final data = await db.getPlans();
    emit(data);
  }

  //adding a plan to the database
  Future<void> addPlan(String planName) async {
    await db.addPlan(planName);
    await loadPlans();
  }

  //deleting plan from the database
  Future<void> deletePlan(String planName) async {
    await db.deletePlan(planName);
    await loadPlans();
  }
}

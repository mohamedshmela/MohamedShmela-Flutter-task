import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:it_legend_task/cubit/filters_cubit.dart';
import 'package:it_legend_task/cubit/plans_cubit.dart';
import 'package:it_legend_task/cubit/products_cubit.dart';
import 'package:it_legend_task/screens/offers_screen.dart';
import 'package:it_legend_task/services/database_service.dart';

void main() {
  final dbService = DatabaseService.instance;
  runApp(MyApp(dbService: dbService));
}

class MyApp extends StatelessWidget {
  final DatabaseService dbService;
  const MyApp({super.key, required this.dbService});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ProductsCubit(dbService)..loadProductsState(),
        ),
        BlocProvider(create: (_) => PlansCubit(dbService)..loadPlans()),
        BlocProvider(create: (_) => FiltersCubit(dbService)..loadFilters()),
      ],
      child: MaterialApp(
        locale: const Locale('ar'),
        theme: ThemeData(textTheme: GoogleFonts.tajawalTextTheme()),
        home: const OffersScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

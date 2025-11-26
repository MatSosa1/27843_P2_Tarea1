import 'package:cleanarch/src/domain/usescases/calculate_upgrade_usecase.dart';
import 'package:cleanarch/src/presentation/viewmodels/operator_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'src/presentation/routes/app_routes.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => OperatorViewmodel(CalculateUpgradeUsecase()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aumento Operario',
      debugShowCheckedModeBanner: false,


      theme: ThemeData(
        colorSchemeSeed: Colors.deepOrange,
        useMaterial3: true,

      ),

      initialRoute: AppRoutes.home,
      routes: AppRoutes.routes,
    );
  }
}

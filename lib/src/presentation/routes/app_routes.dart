import 'package:cleanarch/src/domain/entities/result_operator.dart';
import 'package:cleanarch/src/presentation/views/result_page.dart';
import 'package:flutter/material.dart';
import '../views/home_page.dart';

class AppRoutes {
  static const home = '/';
  static const result = '/result';

  static Map<String, WidgetBuilder> routes = {
    home: (_) =>  HomePage(),
    result: (context) {
      final res = ModalRoute.of(context)!.settings.arguments as ResultOperator;
      return ResultPage(res: res);
    },
  };
}

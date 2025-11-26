import 'package:flutter/material.dart';
import '../../domain/entities/operator.dart';
import '../../domain/entities/result_operator.dart';
import '../../domain/usescases/calculate_upgrade_usecase.dart';

class OperatorViewmodel extends ChangeNotifier {
  final CalculateUpgradeUsecase _usecase;

  OperatorViewmodel(this._usecase);

  ResultOperator? result;

  ResultOperator calculate(double salary, double antique) {
    final op = Operator(salary: salary, antique: antique);

    result = _usecase.execute(op);

    notifyListeners();

    return result!;
  }
}

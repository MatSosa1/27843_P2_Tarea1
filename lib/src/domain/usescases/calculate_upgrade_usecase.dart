import '../entities/operator.dart';
import '../entities/result_operator.dart';

class CalculateUpgradeUsecase {

  ResultOperator execute(Operator op){
    double upgrade = 0;

    //logica del aumento
    if (op.salary < 500) {
      if (op.antique >= 10) {
        upgrade = op.salary * 0.20;
      } else {
        upgrade = op.salary * 0.05;
      }
    }
    final salaryFinal = op.salary + upgrade;
    return ResultOperator(upgrade: upgrade, salaryFinal: salaryFinal);
  }
}
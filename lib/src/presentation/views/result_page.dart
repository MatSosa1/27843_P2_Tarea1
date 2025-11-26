import 'package:cleanarch/src/domain/entities/result_operator.dart';
import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final ResultOperator res;

  const ResultPage({
    super.key,
    required this.res,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Salario: \$${res.salaryFinal}'),
      ),
    );
  }
}
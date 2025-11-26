import 'package:cleanarch/src/presentation/routes/app_routes.dart';
import 'package:cleanarch/src/presentation/viewmodels/operator_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController salaryCtrl = TextEditingController();
  TextEditingController antiqueCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    OperatorViewmodel ovm = context.read<OperatorViewmodel>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Ejercicio'),
      ),
      body: Column(
        children: [
          Text('Ingresa el sueldo del Operario:'),
          TextField(
            controller: salaryCtrl,
            decoration: InputDecoration(
              labelText: 'Sueldo',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))
            ),
          ),
          Text('Ingresa la antiguedad del Operario en años:'),
          TextField(
            controller: antiqueCtrl,
            decoration: InputDecoration(
              labelText: 'Antigüedad',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))
            ),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                AppRoutes.result,
                arguments: ovm.calculate(
                  double.parse(salaryCtrl.text),
                  double.parse(antiqueCtrl.text),
                )
              );
            },
            child: Text('Calcular')
          )
        ],
      ),
    );
  }
}

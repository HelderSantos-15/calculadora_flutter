import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../componentes/visor.dart';
import '../componentes/teclado.dart';
import '../modelos/memoria.dart';

class Calculatora extends StatefulWidget {
  const Calculatora({super.key});

  @override
  State<Calculatora> createState() => _CalculatoraState();
}

class _CalculatoraState extends State<Calculatora> {
  final Memoria memoria = Memoria();

  void _pressionado(String comando) {
    if (kDebugMode) {
      // Mostra no console qual tecla foi pressionada (útil para depuração inicial).
      print('Tecla: $comando');
    }
    setState(() {
      memoria.tratarDigito(comando);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Fixa a orientação em retrato, como indicado nos slides.
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Visor(memoria.valorNoVisor),
            const SizedBox(height: 8),
            Teclado(_pressionado),
          ],
        ),
      ),
    );
  }
}
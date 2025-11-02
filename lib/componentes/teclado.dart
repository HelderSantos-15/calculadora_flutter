import 'package:flutter/material.dart';

class Teclado extends StatelessWidget {
  final void Function(String) onPressed;
  const Teclado(this.onPressed, {super.key});

  Widget botao(String texto, {Color cor = const Color.fromRGBO(60, 60, 60, 1)}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: cor,
            padding: const EdgeInsets.all(24),
          ),
          onPressed: () => onPressed(texto),
          child: Text(
            texto,
            style: const TextStyle(fontSize: 28, color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Primeira linha
        Row(
          children: [
            botao('C', cor: Colors.red),
            botao('^', cor: Colors.green),
            botao('!', cor: Colors.green),
            botao('/', cor: Colors.orange),
          ],
        ),
        // Segunda linha
        Row(
          children: [
            botao('7'),
            botao('8'),
            botao('9'),
            botao('*', cor: Colors.orange),
          ],
        ),
        // Terceira linha
        Row(
          children: [
            botao('4'),
            botao('5'),
            botao('6'),
            botao('-', cor: Colors.orange),
          ],
        ),
        // Quarta linha
        Row(
          children: [
            botao('1'),
            botao('2'),
            botao('3'),
            botao('+', cor: Colors.orange),
          ],
        ),
        // Quinta linha
        Row(
          children: [
            botao('0'),
            botao('00'),
            botao('.'),
            botao('=', cor: Colors.blue),
          ],
        ),
      ],
    );
  }
}

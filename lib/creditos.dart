import 'package:flutter/material.dart';

class Creditos extends StatefulWidget {
  const Creditos({super.key});

  @override
  _CreditosState createState() => _CreditosState();
}

class _CreditosState extends State<Creditos> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Créditos'),
        backgroundColor: Colors.red,
      ),
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Text(
                'Disciplina:',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 25.0,
                ),
              ),
              const Text(
                'Desenvolvimento de Software',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 25.0,
                ),
              ),
              const SizedBox(height: 20.0),
              const Text(
                'Prof. Dr. Elvio Gilberto da Silva',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 25.0,
                ),
              ),
              const SizedBox(height: 20.0),
              const Text(
                'Eduardo Dos Santos Martins',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 25.0,
                ),
              ),
              const Text(
                'João Renato Cardoso Marques',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 25.0,
                ),
              ),
              const Text(
                'Leonardo Mota Leite',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 25.0,
                ),
              ),
              const Text(
                'Vinícius Trabuco Gonçalves',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 25.0,
                ),
              ),
              const Text(
                'Yago Vitorato Silva',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 25.0,
                ),
              ),
              const SizedBox(height: 20.0),
              const Text(
                'Desenvolvimento:',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 25.0,
                ),
              ),
              Image.asset('images/Ciencia_da_Computacao.jpg'),
              const SizedBox(height: 20.0),
              const Text(
                'Apoio:',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 25.0,
                ),
              ),
              Image.asset('images/coordenadoria-de-extensao.jpg'),
            ],
          ),
        ),
      ),
    );
  }
}

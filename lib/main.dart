//Base usada : https://docs.flutter.dev/cookbook/navigation/navigation-basics

import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    title: 'Navegação Entre Paginas', 
    home: FirstRoute(), // define qual é a tela inicial
  ));
}

class FirstRoute extends StatelessWidget {
  const FirstRoute({super.key}); // Construtor da classe, chamando o super para chave única

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      backgroundColor: Colors.lightBlue[100], 
      appBar: AppBar( // cabeçalho
        title: const Text('Primeira Pagina'), 
        backgroundColor: Colors.blue,
      ),
      body: Center( 
        child: InkWell( 
          splashColor: Colors.blueAccent, 
          highlightColor: Colors.blue, 
          borderRadius: BorderRadius.circular(50),
          onTap: () { 
            Navigator.push(
              context, 
              MaterialPageRoute<void>(
                builder: (context) => const SecondRoute(), 
              ),
            );
          },
          child: Ink.image( 
            image: const NetworkImage('https://cdn-icons-png.flaticon.com/512/32/32339.png'),
            width: 120, 
            height: 120, 
            fit: BoxFit.cover, 
          ),
        ),
      ),
    );
  }
}

class SecondRoute extends StatelessWidget {
  const SecondRoute({super.key}); 

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      backgroundColor: Colors.green[100],
      appBar: AppBar(
        title: const Text('Segunda Pagina'), 
        backgroundColor: Colors.green, 
      ),
      body: Center( 
        child: InkWell(
          splashColor: Colors.redAccent, 
          borderRadius: BorderRadius.circular(50), 
          onTap: () { 
            Navigator.pop(context);
          },
          child: Ink.image( 
            image: const NetworkImage('https://cdn-icons-png.flaticon.com/512/93/93634.png'),
            width: 100, 
            height: 100,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

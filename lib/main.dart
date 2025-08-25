import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Leitor de Mentes',
      home: MyHomePage(
        title: 'Leitor de Mentes',
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Color _currentColor = const Color.fromARGB(255, 28, 74, 100);

  final TextEditingController textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Iniciar o temporizador para mudar a cor a cada 1 segundo
    Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      setState(() {
        _currentColor = _currentColor == const Color.fromARGB(255, 28, 74, 100)
            ? const Color.fromARGB(255, 22, 58, 80)
            : const Color.fromARGB(255, 28, 74, 100);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 8, 34, 51),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.title,
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(width: 8.0),
            Image.asset(
              "assets/images/cerebro.png",
              width: 30,
              height: 30,
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: AnimatedContainer(
        duration: const Duration(seconds: 1), // Duração da animação
        color: _currentColor, // Cor atual
        child: Center(
            child: Container(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Pense em algo:",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: TextField(
                  controller: textController,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  style: const TextStyle(
                    fontSize: 18.0,
                    color: Color.fromARGB(255, 8, 34, 51),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(5),
                child: ElevatedButton(
                    onPressed: () {
                      String textin = textController.text;
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          Future.delayed(const Duration(seconds: 3), () {
                            Navigator.of(context).pop();
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: const Text('Voce pensou:'),
                                  content: Text(textin),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                        textController.text = " ";
                                      },
                                      child: const Text('Fechar'),
                                    ),
                                  ],
                                );
                              },
                            );
                          });

                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        },
                      );
                    },
                    child: Padding(
                        padding: const EdgeInsets.fromLTRB(3, 15, 3, 15),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "Leia minha mente!",
                              style: TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(
                                width: 8.0), // Espaço entre o texto e a imagem
                            Image.asset(
                              "assets/images/bola.png",
                              width: 30.0,
                              height: 30.0,
                            ),
                          ],
                        ))),
              )
            ],
          ),
        )),
      ),
    );
  }
}

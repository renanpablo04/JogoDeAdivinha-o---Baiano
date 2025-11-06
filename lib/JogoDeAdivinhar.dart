import 'package:flutter/material.dart';

void main() {
  runApp(const GuessGameApp());
}

class GuessGameApp extends StatelessWidget {
  const GuessGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jogo de Adivinhação',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const GuessPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class GuessPage extends StatefulWidget {
  const GuessPage({super.key});

  @override
  State<GuessPage> createState() => _GuessPageState();
}

class _GuessPageState extends State<GuessPage> {
  int min = 0;
  int max = 100;
  int guess = 50;
  int attempts = 1;
  bool finished = false;

  void _restartGame() {
    setState(() {
      min = 0;
      max = 100;
      guess = 50;
      attempts = 1;
      finished = false;
    });
  }

  void _higher() {
    setState(() {
      min = guess + 1;
      guess = ((min + max) ~/ 2);
      attempts++;
    });
  }

  void _lower() {
    setState(() {
      max = guess - 1;
      guess = ((min + max) ~/ 2);
      attempts++;
    });
  }

  void _correct() {
    setState(() {
      finished = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adivinhe o número!'),
        centerTitle: true,
      ),
      body: Center(
        child: finished
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Acertei! Seu número era $guess!',
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Foram necessárias $attempts tentativas.',
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: _restartGame,
                    child: const Text('Jogar novamente'),
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Pense em um número entre 0 e 100!',
                    style: TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    'Eu acho que é $guess',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text('Seu número é...'),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: _lower,
                        child: const Text('Menor'),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: _correct,
                        child: const Text('Correto!'),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: _higher,
                        child: const Text('Maior'),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}

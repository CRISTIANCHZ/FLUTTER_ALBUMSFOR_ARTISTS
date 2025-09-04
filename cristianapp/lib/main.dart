import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'dart:developer';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo de Cris!',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 15, 182, 51),
        ),
      ),
      home: const MyHomePage(title: 'Bienvenidos al mundo petrista!!!'),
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
  late AudioPlayer _player;



@override
void initState() {
  super.initState();
  _player = AudioPlayer();
  _loadAudio();
}

Future<void> _loadAudio() async {
  try {
    await _player.setAsset('assets/hlplay.mp3');
  } catch (error) {
    log('Error al cargar el audio: $error');
  }
}


  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Text('¡Bienvenido!'),
            const SizedBox(height: 20),
             Image.asset(
            'assets/images/hlavoe.jpg',
            width: 200,
            height: 200,
          ),
            ElevatedButton(
              onPressed: () {
                _player.play();
              },
              child: const Text('Reproducir Música'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                _player.pause();
              },
              child: const Text('Pausar Música'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                _player.stop();
              },
              child: const Text('Detener Música'),
            ),
          ],
        ),
      ),
    );
  }
}

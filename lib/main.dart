import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:video_player/video_player.dart';
import 'dart:developer';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UBIAPP',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 144, 238, 144),
        ),
      ),
      home: const MyHomePage(title: 'UBIAPP DE PETRO'),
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
  late VideoPlayerController _videoController;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();

    // Inicializar el reproductor de audio
    _player = AudioPlayer();
    _loadAudio();

    // Inicializar el controlador de video
    _videoController = VideoPlayerController.asset('assets/video/AGRO_CRIS.mp4');
    _initializeVideoPlayerFuture = _videoController.initialize();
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
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
               const Text(
          'BIENVENIDOS A UBIAPP',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 3, 100, 52),
            letterSpacing: 2,
            fontStyle: FontStyle.italic,
               )),

              // Imagen
              Image.asset(
                'assets/images/Captura.PNG',
                width: 200,
                height: 200,
              ),
              


              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (_videoController.value.isPlaying) {
                      _videoController.pause();
                    } else {
                      _videoController.play();
                    }
                  });
                },
                child: const Text('Reproducir / Pausar Video'),
              ),

             
              // Reproductor de video
              FutureBuilder(
                future: _initializeVideoPlayerFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.done) {
                    return AspectRatio(
                      aspectRatio: _videoController.value.aspectRatio,
                      child: VideoPlayer(_videoController),
                    );
                  } else {
                    return const CircularProgressIndicator();
                  }
                },
              ),

              const SizedBox(height: 10),

              // Botón de reproducción/pausa del video
              
            ],
          ),
        ),
      ),
    );
  }
}

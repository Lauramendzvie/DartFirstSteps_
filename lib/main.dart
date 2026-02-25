import 'package:bancodovini/Screens/Pagina2.dart';
import 'package:bancodovini/Screens/PaginaCartoes.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const Centralizadora());
}

class VideoPlayerScreen extends StatefulWidget {
  const VideoPlayerScreen({super.key});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();

    // criar e armazenar o controle de video player 
    // oferece varias options topzeras pra dar play em videos 
    // de assets, files ou da internet mesmo
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(
        'https://br.pinterest.com/pin/4503668373337882/',
      ),
    );

    _initializeVideoPlayerFuture = _controller.initialize();
  }

  @override
  void dispose() {
    // tras mais "certeza" do que esta sendo feito
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // vou completar no próximo passo
    return Scaffold(
      appBar: AppBar(
        title: const Text("Video Player"),
      ),
      body: FutureBuilder(
        future: _initializeVideoPlayerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return Center(
              child: AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              ),
            );
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // ta pegando o play e o pause em uma chamada que define o estado 
          setState(() {
            // se o video estiver rodando, pause-o
            if (_controller.value.isPlaying) {
              _controller.pause();
            } else {
              _controller.play();
            }
          });
        },
        child: Icon(
          _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
        ),
      ),
    );
  }
}

class Centralizadora extends StatelessWidget {
  const Centralizadora({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 61, 161, 64),
        ),
      ),
      debugShowCheckedModeBanner: false, // remove a faixa chataaa amarela
      home: const TelaInicial(),
    );
  }
}

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Banco Papoi"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),

          // “Cartãozinho” de saldo, to simulando um cartaozito aqui
          Container(
            width: 320,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.green[200],
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Center(
              child: Text(
                "Saldo: R\$ 0,42", // realismo puro vai tomandoKKKKKKKKKKK
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          const SizedBox(height: 30),

          // Botão que leva voce para a área de pagar seus muitos Pix's, fazer trocentos pixes e ficar só no pix o teempo todoaaaaaaaaa
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Pagina2()),
              );
            },
            child: const Text(
              "Acessar meu Pix",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Botão pra ir pra tela dos cartoes ricos
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green[700],
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PaginaCartoes()),
              );
            },
            child: const Text(
              "Ver meus cartões",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 40),

          // Título transactioons
          const Text(
            "Últimas transações",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          // “Mini extrato” com um estilinho
          Container(
            width: 320,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("• Pix do Vinição da galera - R\$ 12,00"),
                Text("• Pix do Luca Dias - R\$ 30,00"),
                Text("• Pix do Leonardo - R\$ 8,50"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
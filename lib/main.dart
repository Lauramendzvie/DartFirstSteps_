import 'package:bancodovini/Screens/Pagina2.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Centralizadora());
}

class Centralizadora extends StatelessWidget {
  const Centralizadora({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // tira a faixa amarela
      home: TelaInicial(),
    );
  }
}

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        title: const Text("Banco Papoi"),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),

          // pode se dizer que isso parece um cartão de saldo maaas 
          Container(
            width: 320,
            height: 120,
            color: Colors.green[200],
            child: const Center(
              child: Text(
                "Saldo: R\$ 0,42", // parecido com a realidade
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          // “botãozito” que leva ao Pix
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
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
              ),
            ),
          ),

          const SizedBox(height: 40),

          // mini transações falsas pra deixar mais aesthetic sla KKKKK
          const Text(
            "Últimas transações",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Container(
            width: 320,
            color: Colors.white,
            padding: const EdgeInsets.all(8),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("• Pix do vinição da galera - R\$ 12,00"),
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
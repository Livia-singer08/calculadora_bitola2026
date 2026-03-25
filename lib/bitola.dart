import 'package:flutter/material.dart';

class Bitola extends StatefulWidget {
  const Bitola({super.key});

  @override
  State<Bitola> createState() => _BitolaState();
}

class _BitolaState extends State<Bitola> {
  double distancia = 0.0;
  double corrente = 0.0;

  double calcular110() {
    return (2 * corrente * distancia) / 294.64;
  }

  double calcular220() {
    return (2 * corrente * distancia) / 510.4;
  }

  void resultado() {
    if (mounted) {
      showDialog(
        context: context,
        builder: (BuildContext context) => AlertDialog(
          title: const Text("Resultado"),
          content: Text(
            "Bitola para 110V: ${calcular110().toStringAsFixed(2)} mm²\n"
            "Bitola para 220V: ${calcular220().toStringAsFixed(2)} mm²",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/fundo.webp"),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Color.fromRGBO(0, 0, 0, 0.3),
              BlendMode.dstATop,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 30.0,
            children: [
              const Center(
                child: Text(
                  "Calculadora de Bitola (mm²)",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ),

              TextField(
                decoration: const InputDecoration(
                  labelText: "Distância (m)",
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  distancia = double.tryParse(value) ?? 0;
                },
              ),

              TextField(
                decoration: const InputDecoration(
                  labelText: "Corrente (A)",
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  corrente = double.tryParse(value) ?? 0;
                },
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: () => resultado(),
                    child: const Text("Calcular"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
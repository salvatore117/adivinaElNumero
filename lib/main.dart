import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late int numeroSecreto;
  int intentos = 2;
  int? opcionselecionada;
  bool victoria = false;
  bool juegoTerminado = false;

  @override
  void initState() {
    super.initState();
    reiniciarjuego();
  }

  void reiniciarjuego() {
    setState(() {
      numeroSecreto = Random().nextInt(10) + 1;
      intentos = 2;
      opcionselecionada = null;
      victoria = false;
      juegoTerminado = false;
    });
  }

  void reglasDeJuego(int numero) {
    if (juegoTerminado) return;
    setState(() {
      opcionselecionada = numero;
      if (opcionselecionada == numeroSecreto) {
        victoria = true;
        juegoTerminado = true;
      } else {
        intentos--;
      }
      if (intentos <= 0) {
        victoria = false;
        juegoTerminado = true;
      }
    });
  }




  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                juegoTerminado
                    ? (victoria ? "GANASTE!!!" : "PERDISTE!!!")
                    : "INTENTOS: $intentos ",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: juegoTerminado
                      ? (victoria ? Colors.green : Colors.red)
                      : Colors.black,
                ),
              ),
              const SizedBox(height: 30),
              Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: juegoTerminado
                      ? (victoria ? Colors.green : Colors.red)
                      : Colors.blue,
                  border: Border.all(width: 4),
                ),
                alignment: Alignment.center,
                child: Text(
                  juegoTerminado ? "$numeroSecreto" : "?",
                  style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 30),

              Wrap(
                spacing: 30,
                runSpacing: 20,
                children: List.generate(10, (index) {
                  int numeroBoton = index + 1;

                  Color colorFondo = Colors.blueAccent;
                  if (opcionselecionada == numeroBoton) {
                    colorFondo = (numeroBoton == numeroSecreto)
                        ? Colors.green
                        : Colors.red;
                  }

                  return GestureDetector(
                    onTap: () => reglasDeJuego(numeroBoton),
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: colorFondo,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          const BoxShadow(blurRadius: 4, color: Colors.black),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "$numeroBoton",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(height: 30),

              if (juegoTerminado == true)
                ElevatedButton(
                  onPressed: reiniciarjuego,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                  ),
                  child: const Text(
                    "REINICIAR",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}


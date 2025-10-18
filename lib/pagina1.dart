import 'package:flutter/material.dart';
import 'package:viagem/calcula.dart';

class Pagina1 extends StatefulWidget {
  const Pagina1({super.key});

  @override
  State<Pagina1> createState() => _Pagina1State();
}

class _Pagina1State extends State<Pagina1> {
  final distanciaController = TextEditingController();
  final precoController = TextEditingController();
  final consumoController = TextEditingController();
  final velocidadeController = TextEditingController();

  double custo = 0.0;
  double tempo = 0.0;

  void calcular() {
    double distancia = double.parse(distanciaController.text);
    double preco = double.parse(precoController.text);
    double consumo = double.parse(consumoController.text);
    double velocidade = double.parse(velocidadeController.text);

    if (distancia <= 0 || preco <= 0 || consumo <= 0 || velocidade <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, ingrese solo números positivos en todos los campos'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
      final calculo = Calcula(
        distancia: distancia,
        precoCombustivel: preco,
        consumo: consumo,
        velocidadeMedia: velocidade,
      );

      setState(() {
        custo = calculo.calcularCusto();
        tempo = calculo.calcularTempo();
      });
  }
  void limparCampos() {
    setState(() {
      distanciaController.clear();
      precoController.clear();
      consumoController.clear();
      velocidadeController.clear();
      custo = 0.0;
      tempo = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Custo e Tempo de Viagem",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 238, 187, 110),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: distanciaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Distância (km)",
              ),
            ),
            TextField(
              controller: precoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Preço do combustível (R\$/L)",
              ),
            ),
            TextField(
              controller: consumoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Consumo do veículo (km/L)",
              ),
            ),
            TextField(
              controller: velocidadeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Velocidade média (km/h)",
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: calcular,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 238, 187, 110),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: Text(
                      "Calcular",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: limparCampos,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 197, 196, 196),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: Text(
                      "Limpiar",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 242, 181, 90),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: const Color.fromARGB(255, 242, 181, 90),
                  width: 1,
                ),
              ),
              child: Column(
                children: [
                  Text(
                     "CUSTO ESTIMADO: R\$ ${custo.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "TEMPO ESTIMADO: ${tempo.toStringAsFixed(2)} horas",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
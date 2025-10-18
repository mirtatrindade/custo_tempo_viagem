import 'package:flutter/material.dart';
import 'package:viagem/pagina1.dart';

void main() {
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Custo e tempo de viagem",
      debugShowCheckedModeBanner: false,
      home: Pagina1(),
    );
  }
}

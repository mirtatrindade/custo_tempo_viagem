class Calcula {
  final double distancia;
  final double precoCombustivel;
  final double consumo;
  final double velocidadeMedia;

  Calcula({
    required this.distancia,
    required this.precoCombustivel,
    required this.consumo,
    required this.velocidadeMedia,
  });

  double calcularCusto(){
    return (distancia/consumo)*precoCombustivel;
  }

  double calcularTempo(){
    return distancia/velocidadeMedia;
  }
}
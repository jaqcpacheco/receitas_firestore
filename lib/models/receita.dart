class Receita {
  String? id;
  String nome;
  String categoria;
  String tempo;

  Receita({
    this.id,
    required this.nome,
    required this.categoria,
    required this.tempo,
  });

  factory Receita.fromMap(
    String id,
    Map<String, dynamic> map,
  ) {
    return Receita(
      id: id,
      nome: map['nome'] ?? '',
      categoria: map['categoria'] ?? '',
      tempo: map['tempo'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nome': nome,
      'categoria': categoria,
      'tempo': tempo,
    };
  }
}
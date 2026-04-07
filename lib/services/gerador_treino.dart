import '../models/exercicio.dart';
import '../models/treino.dart';

class GeradorTreino {
  static final List<Exercicio> banco = [
    Exercicio(
      nome: "Rondo",
      categoria: "posse",
      intensidade: "media",
      jogadores: 7,
      duracao: 15,
    ),
    Exercicio(
      nome: "Finalização rápida",
      categoria: "ataque",
      intensidade: "alta",
      jogadores: 6,
      duracao: 15,
    ),
    Exercicio(
      nome: "Pressão alta",
      categoria: "defesa",
      intensidade: "alta",
      jogadores: 10,
      duracao: 20,
    ),
    Exercicio(
      nome: "Aquecimento leve",
      categoria: "aquecimento",
      intensidade: "baixa",
      jogadores: 10,
      duracao: 10,
    ),
  ];

  static Treino gerar(String tatica) {
    List<Exercicio> selecionados = [];

    // Sempre começa com aquecimento
    selecionados.add(banco.firstWhere((e) => e.categoria == "aquecimento"));

    if (tatica == "4-3-3") {
      selecionados.addAll(
        banco.where((e) => e.categoria == "posse" || e.categoria == "ataque"),
      );
    } else if (tatica == "4-4-2") {
      selecionados.addAll(
        banco.where((e) => e.categoria == "defesa" || e.categoria == "ataque"),
      );
    } else {
      selecionados.addAll(banco);
    }

    int duracaoTotal = selecionados.fold(0, (sum, e) => sum + e.duracao);

    return Treino(
      exercicios: selecionados,
      tatica: tatica,
      duracaoTotal: duracaoTotal,
    );
  }
}

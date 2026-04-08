import '../models/exercicio.dart';
import '../models/treino.dart';

class GeradorTreino {
  static final List<Exercicio> banco = [
    // --- AQUECIMENTO (Warm-up) ---
    Exercicio(nome: "Ativação Neuromuscular", categoria: "aquecimento", intensidade: "Baixa", jogadores: 22, duracao: 10),
    Exercicio(nome: "Rondo de Aquecimento (6x2)", categoria: "aquecimento", intensidade: "Média", jogadores: 8, duracao: 12),

    // --- POSSE DE BOLA ---
    Exercicio(nome: "Manutenção em Superioridade Numérica", categoria: "Posse de Bola", intensidade: "Média", jogadores: 15, duracao: 20),
    Exercicio(nome: "Posse de Progressão (Jogo de Apoios)", categoria: "Posse de Bola", intensidade: "Alta", jogadores: 18, duracao: 25),

    // --- TRANSIÇÕES ---
    Exercicio(nome: "Transição Ofensiva: Ataque Rápido G+4x3", categoria: "Transição Ofensiva", intensidade: "Alta", jogadores: 8, duracao: 20),
    Exercicio(nome: "Transição Defensiva: Pressão Pós-Perda", categoria: "Transição Defensiva", intensidade: "Máxima", jogadores: 12, duracao: 15),
    Exercicio(nome: "Reação ao Perder a Bola (Gegenpressing)", categoria: "Transição Defensiva", intensidade: "Máxima", jogadores: 12, duracao: 15),

    // --- ORGANIZAÇÃO (Estrutural) ---
    Exercicio(nome: "Bloco Médio: Compactação Lateral", categoria: "Organização Defensiva", intensidade: "Média", jogadores: 10, duracao: 25),
    Exercicio(nome: "Organização Defensiva: Basculação de Linhas", categoria: "Organização Defensiva", intensidade: "Alta", jogadores: 10, duracao: 20),
    Exercicio(nome: "Saída de Bola vs Pressão Alta", categoria: "Organização Ofensiva", intensidade: "Alta", jogadores: 11, duracao: 25),
    Exercicio(nome: "Organização Ofensiva: Ataque Posicional", categoria: "Organização Ofensiva", intensidade: "Alta", jogadores: 11, duracao: 30),
    Exercicio(nome: "Finalização em Cruzamentos", categoria: "Organização Ofensiva", intensidade: "Alta", jogadores: 10, duracao: 20),

    // --- CONTRA-ATAQUE ---
    Exercicio(nome: "Contra-golpe em 3 toques", categoria: "Contra-ataque", intensidade: "Alta", jogadores: 6, duracao: 15),
    Exercicio(nome: "Ataque Rápido: Exploração de Corredores", categoria: "Contra-ataque", intensidade: "Alta", jogadores: 8, duracao: 18),

    // --- VOLTA À CALMA (Cool Down) ---
    Exercicio(nome: "Flexibilidade e Feedback Tático", categoria: "volta_calma", intensidade: "Baixa", jogadores: 22, duracao: 10),
  ];

  static Treino gerar(String tatica, String objetivo) {
    List<Exercicio> selecionados = [];

    // 1. Início: Aquecimento (Essencial em qualquer Dossier)
    try {
      selecionados.add(banco.firstWhere((e) => e.categoria == "aquecimento"));
    } catch (e) {}

    // 2. Core: Objetivo Selecionado (As 6 opções que você pediu)
    // Filtramos todos os exercícios do tema escolhido
    var focoPrincipal = banco.where((e) => e.categoria == objetivo).toList();
    if (focoPrincipal.isNotEmpty) {
      // Adiciona até 2 exercícios do tema principal para dar substância ao treino
      selecionados.addAll(focoPrincipal.take(2));
    }

    // 3. Complemento Tático Dinâmico (Referência Dossier do Treinador)
    // A IA escolhe um exercício extra baseado na formação
    if (tatica == "4-3-3") {
      // 4-3-3 prioriza Organização Ofensiva (Amplitude)
      _adicionarComplemento(selecionados, "Organização Ofensiva");
    } else if (tatica == "4-4-2") {
      // 4-4-2 prioriza Organização Defensiva (Linhas compactas)
      _adicionarComplemento(selecionados, "Organização Defensiva");
    } else if (tatica == "3-5-2") {
      // 3-5-2 prioriza Contra-ataque ou Posse (Alas)
      _adicionarComplemento(selecionados, "Contra-ataque");
    }

    // 4. Final: Volta à Calma (Feedback do Professor)
    try {
      selecionados.add(banco.firstWhere((e) => e.categoria == "volta_calma"));
    } catch (e) {}

    int duracaoTotal = selecionados.fold(0, (sum, e) => sum + e.duracao);

    return Treino(
      exercicios: selecionados,
      tatica: tatica,
      duracaoTotal: duracaoTotal,
    );
  }

  // Função auxiliar para evitar duplicados e adicionar lógica
  static void _adicionarComplemento(List<Exercicio> lista, String categoria) {
    var comp = banco.where((e) => e.categoria == categoria && !lista.contains(e)).toList();
    if (comp.isNotEmpty) {
      lista.add(comp.first);
    }
  }
}
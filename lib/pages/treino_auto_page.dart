import 'package:flutter/material.dart';
import '../services/gerador_treino.dart';
import '../models/treino.dart';

class GerarTreinoPage extends StatefulWidget {
  @override
  _GerarTreinoPageState createState() => _GerarTreinoPageState();
}

class _GerarTreinoPageState extends State<GerarTreinoPage> {
  String tatica = "4-3-3";
  // O estilo inicial agora bate com uma categoria real do Gerador
  String estilo = "Transição Ofensiva";
  bool carregando = false;
  Treino? treino; // Mudou de dynamic para Treino?

  // Lista de objetivos que batem com nosso GeradorTreino
  final List<String> estilosDisponiveis = [
    "Transição Ofensiva",
    "Transição Defensiva",
    "Posse de Bola",
    "Contra-ataque",
    "Organização Defensiva",
    "Organização Ofensiva",
  ];

  void gerarTreino() async {
    setState(() => carregando = true);

    // Simulando o delay de processamento da IA para efeito visual
    await Future.delayed(Duration(seconds: 2));

    setState(() {
      carregando = false;
      // Chamando a inteligência que criamos no arquivo gerador_treino.dart
      treino = GeradorTreino.gerar(tatica, estilo);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        title: Text(
          "IA Coach Mode",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.purpleAccent,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderIA(),
            SizedBox(height: 25),

            Text(
              "Configurações da IA",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 15),

            // Formação
            _buildSectionLabel("Formação Tática Base"),
            _buildTaticaSelector(),
            SizedBox(height: 20),

            // Objetivo Principal (Substituindo o antigo Estilo)
            _buildSectionLabel("Foco Principal da Sessão"),
            _buildEstiloSelector(),
            SizedBox(height: 30),

            // Botão Gerar
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: carregando ? null : gerarTreino,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purpleAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 8,
                  shadowColor: Colors.purpleAccent.withOpacity(0.5),
                ),
                child:
                    carregando
                        ? CircularProgressIndicator(color: Colors.white)
                        : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.auto_awesome),
                            SizedBox(width: 10),
                            Text(
                              "GERAR SESSÃO INTELIGENTE",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
              ),
            ),
            SizedBox(height: 30),

            // Resultado
            Expanded(child: _buildResultSection()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderIA() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.purple.withOpacity(0.3),
            Colors.blue.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.purpleAccent.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(Icons.psychology, size: 50, color: Colors.purpleAccent),
          SizedBox(width: 15),
          Expanded(
            child: Text(
              "Nossa IA cruza a sua formação com o foco da sessão para montar o plano ideal.",
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        label,
        style: TextStyle(color: Colors.grey, fontSize: 12, letterSpacing: 1.1),
      ),
    );
  }

  Widget _buildTaticaSelector() {
    List<String> taticas = ["4-3-3", "4-4-2", "3-5-2"];
    return Wrap(
      spacing: 10,
      children:
          taticas.map((t) {
            bool isSelected = tatica == t;
            return ChoiceChip(
              label: Text(t),
              selected: isSelected,
              onSelected: (val) => setState(() => tatica = t),
              selectedColor: Colors.purpleAccent,
              backgroundColor: Color(0xFF1E1E1E),
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.grey,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            );
          }).toList(),
    );
  }

  // Transformei o antigo Dropdown em Chips para facilitar o clique rápido
  Widget _buildEstiloSelector() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children:
          estilosDisponiveis.map((e) {
            bool isSelected = estilo == e;
            return ChoiceChip(
              label: Text(e, style: TextStyle(fontSize: 12)),
              selected: isSelected,
              onSelected: (val) => setState(() => estilo = e),
              selectedColor: Colors.purpleAccent.withOpacity(0.8),
              backgroundColor: Color(0xFF1E1E1E),
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.grey,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            );
          }).toList(),
    );
  }

  Widget _buildResultSection() {
    if (treino == null && !carregando) {
      return Center(
        child: Text(
          "Defina os parâmetros acima",
          style: TextStyle(color: Colors.white24),
        ),
      );
    }
    if (carregando) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Processando variáveis táticas...",
              style: TextStyle(color: Colors.purpleAccent),
            ),
            SizedBox(height: 10),
            LinearProgressIndicator(
              backgroundColor: Colors.white10,
              color: Colors.purpleAccent,
            ),
          ],
        ),
      );
    }

    // Se o treino foi gerado com sucesso
    return Column(
      children: [
        // Resumo do Treino
        Container(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.purpleAccent.withOpacity(0.1),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Plano Gerado",
                style: TextStyle(
                  color: Colors.purpleAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "⏱ ${treino!.duracaoTotal} min",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 15),

        // Lista de Exercícios vindos do modelo
        Expanded(
          child: ListView.builder(
            itemCount: treino!.exercicios.length,
            itemBuilder: (context, index) {
              final ex = treino!.exercicios[index];
              return Container(
                margin: EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.white10),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.purpleAccent.withOpacity(0.2),
                    child: Text(
                      "${index + 1}",
                      style: TextStyle(color: Colors.purpleAccent),
                    ),
                  ),
                  title: Text(
                    ex.nome,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  subtitle: Text(
                    "${ex.duracao} min • Intensidade ${ex.intensidade}",
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  trailing: Icon(
                    Icons.psychology_outlined,
                    color: Colors.white24,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

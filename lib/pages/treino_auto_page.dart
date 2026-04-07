import 'package:flutter/material.dart';

class GerarTreinoPage extends StatefulWidget {
  @override
  _GerarTreinoPageState createState() => _GerarTreinoPageState();
}

class _GerarTreinoPageState extends State<GerarTreinoPage> {
  String tatica = "4-3-3";
  String estilo = "Posse de Bola";
  bool carregando = false;
  dynamic treino; // Use seu modelo Treino aqui

  void gerarTreino() async {
    setState(() => carregando = true);

    // Simulando o delay da IA
    await Future.delayed(Duration(seconds: 2));

    setState(() {
      carregando = false;
      // Simulação do seu GeradorTreino.gerar(tatica)
      treino = {
        "duracaoTotal": 90,
        "exercicios": [
          {
            "nome": "Aquecimento Dinâmico",
            "duracao": 15,
            "intensidade": "Baixa",
          },
          {
            "nome": "Rondo (Bobinho) Posicional",
            "duracao": 20,
            "intensidade": "Média",
          },
          {
            "nome": "Coletivo em Campo Reduzido",
            "duracao": 40,
            "intensidade": "Alta",
          },
        ],
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "IA Coach Mode",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.purpleAccent,
          ),
        ),
        centerTitle: true,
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

            // Seletor de Tática Moderno
            _buildSectionLabel("Formação Tática"),
            _buildTaticaSelector(),

            SizedBox(height: 20),

            _buildSectionLabel("Estilo de Jogo"),
            _buildEstiloSelector(),

            SizedBox(height: 30),

            // Botão de Gerar com Estilo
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
                              "GERAR TREINO INTELIGENTE",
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

            // Resultado da IA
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
              "Nossa inteligência analisará sua formação para otimizar o tempo e a intensidade.",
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
    List<String> taticas = ["4-3-3", "4-4-2", "3-5-2", "4-2-3-1"];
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

  Widget _buildEstiloSelector() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(15),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: estilo,
          isExpanded: true,
          dropdownColor: Color(0xFF1E1E1E),
          style: TextStyle(color: Colors.white),
          items:
              ["Posse de Bola", "Contra-ataque", "Pressão Alta"].map((e) {
                return DropdownMenuItem(value: e, child: Text(e));
              }).toList(),
          onChanged: (val) => setState(() => estilo = val!),
        ),
      ),
    );
  }

  Widget _buildResultSection() {
    if (treino == null && !carregando) {
      return Center(
        child: Text(
          "Defina a tática acima",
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
              "IA analisando esquemas...",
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
    return ListView.builder(
      itemCount: treino["exercicios"].length,
      itemBuilder: (context, index) {
        final ex = treino["exercicios"][index];
        return Container(
          margin: EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.white10),
          ),
          child: ListTile(
            leading: Icon(Icons.bolt, color: Colors.yellowAccent),
            title: Text(
              ex["nome"],
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              "${ex["duracao"]} min • Intensidade ${ex["intensidade"]}",
              style: TextStyle(color: Colors.grey),
            ),
          ),
        );
      },
    );
  }
}

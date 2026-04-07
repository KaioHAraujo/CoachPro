import 'package:flutter/material.dart';

class CriarTreinoPage extends StatefulWidget {
  @override
  _CriarTreinoPageState createState() => _CriarTreinoPageState();
}

class _CriarTreinoPageState extends State<CriarTreinoPage> {
  final List<Map<String, String>> exercicios = [];

  void adicionarExercicio() {
    setState(() {
      exercicios.add({
        "nome": "Exercício ${exercicios.length + 1}",
        "tempo": "15 min",
        "objetivo": "Transição de bola"
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Plano de Treino", style: TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(icon: Icon(Icons.save_outlined, color: Colors.greenAccent), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // --- QUADRO TÁTICO ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xFF1B3D2F), // Verde grama escuro
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white24, width: 2),
                  image: DecorationImage(
                    image: AssetImage('assets/campo_fundo.png'), // Se tiver um asset de campo
                    fit: BoxFit.cover,
                    opacity: 0.3,
                  ),
                ),
                child: Stack(
                  children: [
                    // Linhas do campo (Simulação visual com CustomPaint ou ícones)
                    Center(child: Container(width: 2, color: Colors.white10)),
                    Center(child: Container(
                      height: 80, width: 80, 
                      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white10, width: 2)),
                    )),
                    // Ícones de Jogadores (Exemplos estáticos)
                    Positioned(top: 20, left: 40, child: _buildPlayerMarker("GK", Colors.yellow)),
                    Positioned(bottom: 40, right: 60, child: _buildPlayerMarker("10", Colors.redAccent)),
                    Positioned(top: 60, right: 100, child: _buildPlayerMarker("9", Colors.redAccent)),
                    
                    Positioned(
                      bottom: 10,
                      right: 10,
                      child: IconButton(
                        icon: Icon(Icons.fullscreen, color: Colors.white70),
                        onPressed: () => print("Abrir quadro completo"),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),

          // --- HEADER DA LISTA ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Cronograma", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                Text("${exercicios.length} Atividades", style: TextStyle(color: Colors.greenAccent, fontSize: 14)),
              ],
            ),
          ),

          // --- LISTA DE EXERCÍCIOS ---
          Expanded(
            child: exercicios.isEmpty 
              ? _buildEmptyState()
              : ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  itemCount: exercicios.length,
                  itemBuilder: (context, index) {
                    return _buildExercicioCard(index);
                  },
                ),
          ),

          // --- BOTÃO ADICIONAR ---
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: adicionarExercicio,
                icon: Icon(Icons.add_circle_outline),
                label: Text("ADICIONAR EXERCÍCIO", style: TextStyle(fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayerMarker(String label, Color color) {
    return Container(
      padding: EdgeInsets.all(6),
      decoration: BoxDecoration(color: color, shape: BoxShape.circle, boxShadow: [BoxShadow(blurRadius: 4, color: Colors.black45)]),
      child: Text(label, style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildExercicioCard(int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(10)),
          child: Text("${index + 1}", style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold)),
        ),
        title: Text(exercicios[index]["nome"]!, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        subtitle: Text(exercicios[index]["objetivo"] ?? "Toque para descrever", style: TextStyle(color: Colors.grey, fontSize: 12)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.access_time, color: Colors.orangeAccent, size: 18),
            Text(exercicios[index]["tempo"]!, style: TextStyle(color: Colors.white, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Alterado para history_edu ou edit_note
        Icon(Icons.edit_note, size: 80, color: Colors.white10), 
        SizedBox(height: 10),
        Text("Nenhum exercício adicionado", style: TextStyle(color: Colors.white24)),
      ],
    );
  }
}
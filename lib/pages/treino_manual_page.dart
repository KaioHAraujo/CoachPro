import 'package:flutter/material.dart';

class CriarTreinoPage extends StatefulWidget {
  @override
  _CriarTreinoPageState createState() => _CriarTreinoPageState();
}

class _CriarTreinoPageState extends State<CriarTreinoPage> {
  final List<Map<String, String>> exercicios = [];
  String tipoCampo = "Campo Inteiro";

  void adicionarExercicio() {
    setState(() {
      exercicios.add({
        "nome": "Exercício ${exercicios.length + 1}",
        "tempo": "15 min",
        "objetivo": "Fase de construção",
        "material": "Cones e Estacas"
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        title: Text("Planejamento Manual", style: TextStyle(fontSize: 18)),
        actions: [
          IconButton(
            icon: Icon(Icons.layers_outlined, color: Colors.greenAccent),
            onPressed: () {
              // Simulação de troca de tipo de campo
              setState(() {
                tipoCampo = tipoCampo == "Campo Inteiro" ? "Meio Campo" : "Campo Inteiro";
              });
            },
          ),
          IconButton(icon: Icon(Icons.check_circle_outline, color: Colors.greenAccent), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // --- QUADRO TÁTICO PROFISSIONAL ---
          _buildTacticalBoard(),

          // --- BARRA DE MATERIAIS SÉRUE (REFERÊNCIA DOSSIER) ---
          _buildMaterialBar(),

          // --- LISTA DE EXERCÍCIOS ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Sessão de Treino", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(color: Colors.orangeAccent.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                  child: Text("${exercicios.length} blocos", style: TextStyle(color: Colors.orangeAccent, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),

          Expanded(
            child: exercicios.isEmpty 
              ? _buildEmptyState()
              : ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  itemCount: exercicios.length,
                  itemBuilder: (context, index) => _buildExercicioCard(index),
                ),
          ),

          // --- BOTÃO DE AÇÃO ---
          _buildAddButton(),
        ],
      ),
    );
  }

  Widget _buildTacticalBoard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Container(
          decoration: BoxDecoration(
            color: Color(0xFF1B3D2F),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white10, width: 2),
            boxShadow: [BoxShadow(color: Colors.black54, blurRadius: 10, offset: Offset(0, 4))],
          ),
          child: Stack(
            children: [
              // Linhas do Campo
              Center(child: Container(width: 1.5, color: Colors.white24)),
              Center(child: Container(
                height: 70, width: 70, 
                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white24, width: 1.5)),
              )),
              
              // Título do tipo de campo
              Positioned(top: 10, left: 15, child: Text(tipoCampo, style: TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold))),

              // REPRESENTAÇÃO DE MATERIAIS (Referência da imagem enviada)
              Positioned(top: 40, left: 120, child: Icon(Icons.change_history, color: Colors.orangeAccent, size: 14)), // Cone
              Positioned(top: 40, left: 140, child: Icon(Icons.change_history, color: Colors.orangeAccent, size: 14)), // Cone
              Positioned(top: 80, right: 100, child: Icon(Icons.sports_soccer, color: Colors.white, size: 12)), // Bola

              // Marcadores de Jogadores
              Positioned(top: 20, left: 30, child: _buildPlayerMarker("GK", Colors.yellow)),
              Positioned(top: 60, right: 40, child: _buildPlayerMarker("9", Colors.redAccent)),
              Positioned(bottom: 30, left: 100, child: _buildPlayerMarker("5", Colors.blueAccent)),
              
              Positioned(
                bottom: 10,
                right: 10,
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.black45,
                  child: Icon(Icons.zoom_out_map, color: Colors.white, size: 16),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMaterialBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Text("Materiais:", style: TextStyle(color: Colors.grey, fontSize: 12)),
          SizedBox(width: 10),
          _materialIcon(Icons.sports_soccer, "Bola"),
          _materialIcon(Icons.change_history, "Cones"),
          _materialIcon(Icons.format_align_justify, "Escada"),
        ],
      ),
    );
  }

  Widget _materialIcon(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Row(
        children: [
          Icon(icon, size: 14, color: Colors.greenAccent),
          SizedBox(width: 4),
          Text(label, style: TextStyle(color: Colors.white70, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildPlayerMarker(String label, Color color) {
    return Container(
      padding: EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: color, 
        shape: BoxShape.circle, 
        border: Border.all(color: Colors.white, width: 1),
        boxShadow: [BoxShadow(blurRadius: 4, color: Colors.black45)]
      ),
      child: Text(label, style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildExercicioCard(int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: Colors.greenAccent.withOpacity(0.1),
          child: Text("${index + 1}", style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold)),
        ),
        title: Text(exercicios[index]["nome"]!, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(exercicios[index]["objetivo"]!, style: TextStyle(color: Colors.grey, fontSize: 12)),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.inventory_2_outlined, size: 12, color: Colors.orangeAccent),
                SizedBox(width: 4),
                Text(exercicios[index]["material"]!, style: TextStyle(color: Colors.orangeAccent, fontSize: 10)),
              ],
            ),
          ],
        ),
        trailing: Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(8)),
          child: Text(exercicios[index]["tempo"]!, style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Widget _buildAddButton() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton.icon(
          onPressed: adicionarExercicio,
          icon: Icon(Icons.add, size: 20),
          label: Text("NOVO BLOCO DE TREINO"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orangeAccent,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 0,
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.edit_note, size: 80, color: Colors.white10), 
          SizedBox(height: 10),
          Text("Comece a desenhar sua sessão", style: TextStyle(color: Colors.white24)),
        ],
      ),
    );
  }
}
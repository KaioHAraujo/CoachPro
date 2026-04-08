import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        title: Text("Dossier do Treinador", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.settings_outlined, color: Colors.greenAccent),
            onPressed: () {
              // Ação para abrir configurações futuras
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            
            // --- HEADER DO PERFIL ---
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    padding: EdgeInsets.all(4), // Borda externa
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.greenAccent, width: 2),
                    ),
                    child: CircleAvatar(
                      radius: 55,
                      backgroundColor: Colors.greenAccent.withOpacity(0.1),
                      child: Icon(Icons.person, size: 60, color: Colors.greenAccent),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.purpleAccent,
                      shape: BoxShape.circle,
                      border: Border.all(color: Color(0xFF121212), width: 3), // Cria um "vão" visual
                    ),
                    child: Icon(Icons.edit, size: 16, color: Colors.white),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            Text("Kaio Araujo", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white)),
            Text("Treinador Licença A - UEFA", style: TextStyle(color: Colors.grey, fontSize: 14)),
            
            SizedBox(height: 35),
            
            // --- ESTATÍSTICAS DE CARREIRA ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatItem("Sessões", "142", Colors.purpleAccent),
                    _buildDivider(),
                    _buildStatItem("Vitórias", "85", Colors.greenAccent),
                    _buildDivider(),
                    _buildStatItem("Atletas", "48", Colors.blueAccent),
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 35),
            
            // --- FICHA TÉCNICA (Informações) ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Informações Profissionais", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  SizedBox(height: 15),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Column(
                      children: [
                        _buildInfoTile(Icons.email_outlined, "E-mail de Contato", "kaio.araujo@email.com"),
                        Divider(color: Colors.white10, height: 1, indent: 60, endIndent: 20),
                        _buildInfoTile(Icons.sports_soccer, "Clube Atual", "E.C. Vitória"),
                        Divider(color: Colors.white10, height: 1, indent: 60, endIndent: 20),
                        _buildInfoTile(Icons.calendar_month_outlined, "Membro desde", "Julho 2025"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 40),
            
            // --- BOTÃO SAIR ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    // Substitui toda a pilha de telas, voltando para o login limpo
                    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                  },
                  icon: Icon(Icons.logout, color: Colors.redAccent),
                  label: Text("Sair da Conta", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    side: BorderSide(color: Colors.redAccent.withOpacity(0.5)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // --- WIDGETS AUXILIARES ---

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
        SizedBox(height: 4),
        Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 40,
      width: 1,
      color: Colors.white10,
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.purpleAccent.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.purpleAccent, size: 20),
      ),
      title: Text(label, style: TextStyle(color: Colors.grey, fontSize: 12)),
      subtitle: Text(value, style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500)),
    );
  }
}
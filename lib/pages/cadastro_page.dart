import 'package:flutter/material.dart';

class CadastroPage extends StatefulWidget {
  @override
  _CadastroPageState createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();

  bool _obscureText = true;
  String licencaSelecionada = 'Iniciante / Sem Licença'; // Novo campo imersivo

  final List<String> licencas = [
    'Iniciante / Sem Licença',
    'Licença C',
    'Licença B',
    'Licença A',
    'Licença PRO',
  ];

  void cadastrar() {
    if (nomeController.text.isEmpty ||
        emailController.text.isEmpty ||
        senhaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Preencha todos os campos'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Bem-vindo ao time, Professor!'),
        backgroundColor: Colors.greenAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );

    // Volta para a tela de login
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: Colors.greenAccent,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Identidade Visual Menor
              Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  color: Colors.greenAccent.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.sports_soccer,
                  size: 35,
                  color: Colors.greenAccent,
                ),
              ),
              SizedBox(height: 20),

              Text(
                "Nova Conta",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "Comece a planejar suas sessões táticas agora.",
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              SizedBox(height: 40),

              // Campo Nome
              _buildTextField(
                controller: nomeController,
                label: 'Nome Completo',
                icon: Icons.person_outline,
              ),
              SizedBox(height: 20),

              // Campo Email
              _buildTextField(
                controller: emailController,
                label: 'Seu melhor e-mail',
                icon: Icons.email_outlined,
              ),
              SizedBox(height: 20),

              // Campo Licença (Novo - Trazendo a vibe do Dossier)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: licencaSelecionada,
                    isExpanded: true,
                    dropdownColor: Color(0xFF1E1E1E),
                    icon: Icon(Icons.badge_outlined, color: Colors.greenAccent),
                    style: TextStyle(color: Colors.white, fontSize: 16),
                    items:
                        licencas.map((String lic) {
                          return DropdownMenuItem<String>(
                            value: lic,
                            child: Text(lic),
                          );
                        }).toList(),
                    onChanged: (String? novaLicenca) {
                      setState(() {
                        licencaSelecionada = novaLicenca!;
                      });
                    },
                  ),
                ),
              ),
              SizedBox(height: 20),

              // Campo Senha
              _buildTextField(
                controller: senhaController,
                label: 'Crie uma senha',
                icon: Icons.lock_outline,
                isPassword: true,
                obscureText: _obscureText,
                toggleVisibility: () {
                  setState(() => _obscureText = !_obscureText);
                },
              ),

              SizedBox(height: 40),

              // Botão Cadastrar
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: cadastrar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.greenAccent,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 5,
                  ),
                  child: Text(
                    'CADASTRAR',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ),
              SizedBox(height: 24),

              Center(
                child: Text(
                  "Ao se cadastrar, você concorda com nossos Termos de Uso.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white38, fontSize: 12),
                ),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? toggleVisibility,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.grey),
        prefixIcon: Icon(icon, color: Colors.greenAccent),
        suffixIcon:
            isPassword
                ? IconButton(
                  icon: Icon(
                    obscureText ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey,
                  ),
                  onPressed: toggleVisibility,
                )
                : null,
        filled: true,
        fillColor: Color(0xFF1E1E1E),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.greenAccent, width: 1),
        ),
      ),
    );
  }
}

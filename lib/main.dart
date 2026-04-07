import 'package:flutter/material.dart';
// Importando as páginas com os nomes de arquivos que você definiu
import 'pages/home_page.dart';
import 'pages/treino_manual_page.dart';
import 'pages/treino_auto_page.dart';
import 'pages/login_page.dart';
import 'pages/cadastro_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coach Pro AI',
      
      // CONFIGURAÇÃO DE TEMA (Essencial para o visual que criamos)
      theme: ThemeData(
        brightness: Brightness.dark, // Define o app como Dark Mode nativo
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Color(0xFF121212), // Fundo padrão para todas as telas
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
      ),

      // DEFINIÇÃO DE ROTAS (Nomes claros para evitar erro no Navigator)
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginPage(),
        '/cadastro': (context) => CadastroPage(),
        '/home': (context) => HomePage(),
        '/manual': (context) => CriarTreinoPage(),
        '/auto': (context) => GerarTreinoPage(),
      },
    );
  }
}
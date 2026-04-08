import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/treino_manual_page.dart';
import 'pages/treino_auto_page.dart';
import 'pages/login_page.dart';
import 'pages/cadastro_page.dart';
import 'pages/profile_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coach Pro AI',

      // TEMA REFINADO (Estilo Dossier/Moderno)
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.greenAccent,
        // Cor de destaque usada em botões e seleções
        colorScheme: ColorScheme.dark(
          primary: Colors.greenAccent,
          secondary: Colors.purpleAccent,
          surface: Color(0xFF1E1E1E),
        ),
        scaffoldBackgroundColor: Color(0xFF121212),
        
        // Customização padrão para textos
        textTheme: TextTheme(
          headlineMedium: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          bodyMedium: TextStyle(color: Colors.white70),
        ),

        // Customização padrão das AppBars
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF121212),
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.greenAccent),
        ),

        // Estilo padrão dos botões elevados
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.greenAccent,
            foregroundColor: Colors.black,
            textStyle: TextStyle(fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),

      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginPage(),
        '/cadastro': (context) => CadastroPage(),
        '/home': (context) => HomePage(),
        '/manual': (context) => CriarTreinoPage(),
        '/auto': (context) => GerarTreinoPage(),
        '/perfil': (context) => ProfilePage(),
      },
    );
  }
}
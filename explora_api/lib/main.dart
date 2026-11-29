
import 'package:flutter/material.dart';
import 'screens/lista_produtos.dart';

void main() {
  runApp(const ExploraAPI());
}

class ExploraAPI extends StatelessWidget {
  const ExploraAPI({super.key});

  @override
  Widget build(BuildContext context) {
    const lilas = Color(0xFFB99AD9);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ExploraAPI',

      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F6FC),

        colorScheme: ColorScheme.fromSeed(
          seedColor: lilas,
          brightness: Brightness.light,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF8F6FC),
          foregroundColor: Color(0xFF59476D),
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: Color(0xFF59476D),
          ),
        ),

        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 1,
          shadowColor: const Color(0xFFD8C9E8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: lilas,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 14,
            ),
          ),
        ),
      ),

      home: const ListaProdutos(),
    );
  }
}

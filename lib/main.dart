// import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_portfolio/features/view/login_screen.dart';


// void main() {
//   runApp(MyPortFolio());
// }

// class MyPortFolio extends StatelessWidget {
//   const MyPortFolio({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return CupertinoApp(
//       home: BlocProvider(create: (_) => HomeBloc(), child: HomeScreen()),
//     );
//   }
// }
void main() {
  runApp(PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sufair RF — Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        fontFamily: 'Inter',
        scaffoldBackgroundColor: Color(0xFF0F1724),
        textTheme: TextTheme(
          displayLarge: TextStyle(
            fontSize: 44,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          displayMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          bodyLarge: TextStyle(color: Colors.white70, fontSize: 16),
          bodyMedium: TextStyle(color: Colors.white70, fontSize: 14),
        ),
      ),
      scrollBehavior: AppScrollBehavior(),
      home: PortfolioHome(),
    );
  }
}
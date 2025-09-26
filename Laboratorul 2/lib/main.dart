// import 'package:flutter/material.dart';
// import 'home_page.dart';
// import 'publisher_page.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// /// Aplicația principală
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'News UI',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: true,
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
//       ),
//       // Pornim din Home
//       home: const HomePage(),
//       // Rută către pagina „Forbes”
//       routes: {
//         PublisherPage.route: (_) => const PublisherPage(),
//       },
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'home_page.dart';
import 'publisher_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        fontFamily: 'Roboto', // Folosim fontul Roboto
      ),
      home: const HomePage(),
      routes: {
        PublisherPage.route: (_) => const PublisherPage(),
      },
    );
  }
}



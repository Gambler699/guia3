/* AUTOR: MPVV */
import 'package:flutter/material.dart';
import 'package:aplicacion/screens/tabs_screen.dart';
import 'package:aplicacion/pages/pagina02.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      // 👇 puedes cambiar entre TabsScreen (actividad 1/2)
      //    y MyHomePage (actividad 3/4) según la práctica
      initialRoute: 'home',
      routes: {
        'tabs': (context) => const TabsScreen(), // Actividades 1 y 2
        'home': (context) =>
            const MyHomePage(title: 'Página Inicial'), // Actividad 3
        'pagina02': (context) => const Pagina02(), // Actividad 3 y 4
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('Home'),
            ElevatedButton(
              child: const Text("Ir a la página 02"),
              onPressed: () {
                Navigator.pushNamed(context, 'pagina02');
              },
            ),
          ],
        ),
      ),
    );
  }
}

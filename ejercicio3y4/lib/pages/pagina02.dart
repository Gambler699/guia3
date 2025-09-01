import 'package:flutter/material.dart';

class Pagina02 extends StatelessWidget {
  const Pagina02({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Página 02")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "FIREBASE",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Firebase es una plataforma de desarrollo de aplicaciones de Google "
              "que proporciona infraestructura y herramientas para crear, mejorar "
              "y escalar aplicaciones móviles, web y de juegos de forma rápida y eficiente.",
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Regresar a la pantalla anterior
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    "Regresar a la página anterior",
                    style: TextStyle(fontSize: 20),
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.arrow_back_ios),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

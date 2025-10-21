import 'package:flutter/material.dart';

class RegalosPage extends StatelessWidget {
  const RegalosPage({Key? key}) : super(key: key);

  final List<Map<String, String>> regalos = const [
    {
      "name": "Flores",
      "image":
          "https://images.unsplash.com/photo-1572454591674-2739f30d8c40?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    },
    {
      "name": "Chocolates",
      "image":
          "https://images.unsplash.com/photo-1623284060556-37e5ff559dd3?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    },
    {
      "name": "Un libro",
      "image":
          "https://plus.unsplash.com/premium_photo-1664006988924-16f386bcd40e?q=80&w=1073&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    },
    {
      "name": "Joyas",
      "image":
          "https://images.unsplash.com/photo-1606760227091-3dd870d97f1d?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    },
    {
      "name": "Cena romántica",
      "image":
          "https://plus.unsplash.com/premium_photo-1661723293972-68d1368aaed6?q=80&w=1171&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    },
    {
      "name": "Un viaje",
      "image":
          "https://plus.unsplash.com/premium_photo-1664304598312-6de674eb1b79?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Escoge un Regalo 🎁")),
      body: GridView.count(
        crossAxisCount: 3, // Muestra 2 elementos por fila
        childAspectRatio:
            0.8, // Hace que los elementos sean más altos que anchos
        padding: const EdgeInsets.all(16.0),
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
        children: regalos.map((gift) {
          return GestureDetector(
            onTap: () {
              Navigator.pop(context, gift["name"]);
            },
            child: Card(
              elevation: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Image.network(
                      gift["image"]!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Text("Error al cargar la imagen"),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      gift["name"]!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

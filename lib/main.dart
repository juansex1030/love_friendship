import 'package:flutter/material.dart';
import 'package:love_friendship/citas.dart';
import 'package:love_friendship/lugares.dart';
import 'package:love_friendship/regalos.dart';
import 'package:love_friendship/uiinterfaz/uiamistad.dart';
import 'package:love_friendship/uiinterfaz/uiapi2.dart';
import 'package:love_friendship/uiinterfaz/uiapi3.dart';
import 'package:love_friendship/uiinterfaz/uicorreo.dart';
import 'package:love_friendship/uiinterfaz/uiregistropaciente.dart';
import 'package:love_friendship/uiinterfaz/uiregistromedico.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Love & Friendship',
      theme: ThemeData(primarySwatch: Colors.pink),
      home: InicioPage(),
    );
  }
}

class InicioPage extends StatefulWidget {
  @override
  _InicioPageState createState() => _InicioPageState();
}

class _InicioPageState extends State<InicioPage> {
  // Variables para almacenar las selecciones
  String? selectedGift;
  String? selectedPerson;
  String? selectedPlace;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menú Principal ❤️")),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text("Juan Casadiegos"),
              accountEmail: Text("love&friendship"),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(
                  "https://img.pikbest.com/origin/09/17/86/68HpIkbEsTx5u.jpg",
                ),
              ),
              decoration: BoxDecoration(color: Colors.pinkAccent),
            ),
            _buildDrawerItem(
              Icons.card_giftcard,
              "Regalos",
              "Encuentra lo mejor para regalar",
              () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RegalosPage()),
                );
                if (result != null) {
                  setState(() {
                    selectedGift = result;
                  });
                  _checkSelections();
                }
              },
            ),
            _buildDrawerItem(
              Icons.person,
              "Citas",
              "Escoge a tu persona especial",
              () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CitasPage()),
                );
                if (result != null) {
                  setState(() {
                    selectedPerson = result;
                  });
                  _checkSelections();
                }
              },
            ),
            _buildDrawerItem(
              Icons.location_city,
              "Lugares",
              "Escoge el próximo destino",
              () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LugaresPage()),
                );
                if (result != null) {
                  setState(() {
                    selectedPlace = result;
                  });
                  _checkSelections();
                }
              },
            ),
            Card(
              color: Colors.pink.shade100,
              child: ListTile(
                title: Text("los amores de juan"),
                subtitle: Text("romances"),
                leading: Icon(Icons.abc),
                onTap: () {
                  juan().casadiegos(context);
                },
              ),
            ),
            Card(
              color: Colors.pink.shade100,
              child: ListTile(
                title: Text("Registro y consulta pacientes"),
                subtitle: Text("pacientes"),
                leading: Icon(Icons.abc),
                onTap: () {
                  registra().registro(context);
                },
              ),
            ),
            Card(
              color: Colors.pink.shade100,
              child: ListTile(
                title: Text("consulta y registro de consultorios"),
                subtitle: Text("consultorios"),
                leading: Icon(Icons.abc),
                onTap: () {
                  api2().adso2(context);
                },
              ),
            ),
            Card(
              color: Colors.pink.shade100,
              child: ListTile(
                title: Text("consulta medicos"),
                subtitle: Text("medicos"),
                leading: Icon(Icons.abc),
                onTap: () {
                  api3().adso3(context);
                },
              ),
            ),

            Card(
              color: Colors.pink.shade100,
              child: ListTile(
                title: const Text("Registro de Médico"),
                subtitle: const Text("Registrar nuevo médico"),
                leading: const Icon(Icons.person_add),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegistroMedicoScreen(),
                    ),
                  );
                },
              ),
            ),

            Card(
              color: Colors.pink.shade100,
              child: ListTile(
                title: Text("correos"),
                subtitle: Text("bandeja de entrada"),
                leading: Icon(Icons.abc),
                onTap: () {
                  correo2().mail(context);
                },
              ),
            ),
          ],
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 100,
              backgroundImage: NetworkImage(
                "https://img.pikbest.com/origin/09/17/86/68HpIkbEsTx5u.jpg",
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                "¡Crea tu plan perfecto! 💝",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            _buildSelectionStatus("Regalo", selectedGift),
            _buildSelectionStatus("Persona", selectedPerson),
            _buildSelectionStatus("Lugar", selectedPlace),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Card(
      color: Colors.pink.shade100,
      child: ListTile(
        leading: Icon(icon, color: Colors.pink),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        onTap: onTap,
      ),
    );
  }

  Widget _buildSelectionStatus(String category, String? selection) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("$category seleccionado:", style: const TextStyle(fontSize: 16)),
          Text(
            selection ?? "Ninguno",
            style: TextStyle(
              fontSize: 16,
              color: selection == null ? Colors.grey : Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  void _checkSelections() {
    if (selectedGift != null &&
        selectedPerson != null &&
        selectedPlace != null) {
      _showFinalMessage();
    }
  }

  void _showFinalMessage() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("¡Plan Completado! ✨"),
          content: Text(
            "Tienes un regalo perfecto: $selectedGift, una persona especial: $selectedPerson y un lugar mágico: $selectedPlace. ¡Todo listo para crear momentos inolvidables!",
            style: const TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  selectedGift = null;
                  selectedPerson = null;
                  selectedPlace = null;
                });
              },
              child: const Text("Empezar de nuevo"),
            ),
          ],
        );
      },
    );
  }
}

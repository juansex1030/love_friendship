import 'package:flutter/material.dart';
import 'package:love_friendship/api/api.py2.dart';
import '../api/registroconsultorio.dart';

class api2 {
  adso2(BuildContext context) {
    return buscaramor4().then((r) {
      showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              title: Text("Consultorios"),
              actions: [
                IconButton(
                  icon: Icon(Icons.add),
                  onPressed: () => _mostrarFormularioRegistro(context),
                ),
              ],
            ),
            body: Column(
              children: [
                // Barra de búsqueda
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'Buscar consultorio',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      // TODO: Implementar búsqueda
                    },
                  ),
                ),
                // Lista de consultorios
                Expanded(
                  child: ListView.builder(
                    itemCount: r.length,
                    itemBuilder: (BuildContext context, int i) {
                      return Card(
                        elevation: 4,
                        margin: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text(r[i].ConNumero.toString()),
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                          ),
                          title: Text(
                            r[i].ConNombre,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text('Consultorio #${r[i].ConNumero}'),
                          trailing: IconButton(
                            icon: Icon(Icons.info_outline),
                            onPressed: () {
                              _mostrarDetallesConsultorio(context, r[i]);
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () => _mostrarFormularioRegistro(context),
              child: Icon(Icons.add),
              tooltip: 'Registrar Nuevo Consultorio',
            ),
          );
        },
      );
    });
  }

  void _mostrarFormularioRegistro(BuildContext context) {
    final ConNumero = TextEditingController();
    final ConNombre = TextEditingController();
    final ConUbicacion = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Registrar Nuevo Consultorio'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: ConNumero,
                  decoration: InputDecoration(
                    labelText: 'Número de Consultorio',
                    hintText: 'Ej: 101',
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 8),
                TextField(
                  controller: ConNombre,
                  decoration: InputDecoration(
                    labelText: 'Nombre del Consultorio',
                    hintText: 'Ej: Consultorio de Pediatría',
                  ),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: ConUbicacion,
                  decoration: InputDecoration(
                    labelText: 'Ubicación',
                    hintText: 'Ej: Primer Piso, Ala Norte',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () async {
                try {
                  await registrarConsultorio(
                    ConNumero.text,
                    ConNombre.text,
                    ConUbicacion.text,
                  );

                  Navigator.of(context).pop();

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Consultorio registrado exitosamente'),
                      backgroundColor: Colors.green,
                    ),
                  );

                  // Recargar la lista
                  adso2(context);
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Error al registrar: $e'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: Text('Registrar'),
            ),
          ],
        );
      },
    );
  }

  void _mostrarDetallesConsultorio(BuildContext context, consultorio) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Detalles del Consultorio'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                title: Text('Número'),
                subtitle: Text(consultorio.ConNumero.toString()),
              ),
              ListTile(
                title: Text('Nombre'),
                subtitle: Text(consultorio.ConNombre),
              ),
              if (consultorio.ConUbicacion != null)
                ListTile(
                  title: Text('Ubicación'),
                  subtitle: Text(consultorio.ConUbicacion),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }
}

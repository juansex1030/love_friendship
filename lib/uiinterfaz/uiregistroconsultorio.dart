import 'package:flutter/material.dart';
import '../api/registroconsultorio.dart';

final ConNumero = TextEditingController();
final ConNombre = TextEditingController();
final ConUbicacion = TextEditingController();

class RegistroConsultorio {
  void registro(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Registro de Consultorio'),
            backgroundColor: Colors.blue,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                TextFormField(
                  controller: ConNumero,
                  decoration: InputDecoration(
                    label: Text('Número de Consultorio'),
                    hintText: 'Ej: 101',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 16),
                TextFormField(
                  controller: ConNombre,
                  decoration: InputDecoration(
                    label: Text('Nombre del Consultorio'),
                    hintText: 'Ej: Consultorio de Pediatría',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 16),
                TextFormField(
                  controller: ConUbicacion,
                  decoration: InputDecoration(
                    label: Text('Ubicación'),
                    hintText: 'Ej: Primer Piso, Ala Norte',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () async {
                    try {
                      await registrarConsultorio(
                        ConNumero.text,
                        ConNombre.text,
                        ConUbicacion.text,
                      );

                      // Mostrar diálogo de éxito
                      await showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: const Text('¡Éxito!'),
                            content: const Text(
                              'El consultorio ha sido registrado correctamente.',
                            ),
                            icon: const Icon(
                              Icons.check_circle,
                              color: Colors.green,
                              size: 64,
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: const Text('OK'),
                              ),
                            ],
                          );
                        },
                      );

                      // Mostrar SnackBar
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Consultorio registrado exitosamente',
                            style: TextStyle(fontSize: 16),
                          ),
                          backgroundColor: Colors.green,
                          duration: Duration(seconds: 4),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );

                      // Limpiar campos
                      ConNumero.clear();
                      ConNombre.clear();
                      ConUbicacion.clear();

                      // Cerrar el formulario
                      Navigator.pop(context);
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Error al registrar consultorio: $e'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    backgroundColor: Colors.blue,
                  ),
                  child: const Text(
                    'Registrar Consultorio',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

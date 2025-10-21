import 'package:flutter/material.dart';
import '../api/registropaciente.py.dart';
import 'uiconsultapaciente.dart';

final PacNombres = TextEditingController();

final PacApellidos = TextEditingController();

final PacIdentificacion = TextEditingController();

final PacFechaNacimiento = TextEditingController();

final PacSexo = TextEditingController();

class registra {
  void registro(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,

      context: context,

      builder: (context) {
        return Scaffold(
          appBar: AppBar(title: Text('Registro de paciente ')),

          body: Padding(
            padding: const EdgeInsets.all(8.0),

            child: ListView(
              children: [
                TextFormField(
                  controller: PacNombres,

                  decoration: InputDecoration(label: Text('nombres')),
                ),

                TextFormField(
                  controller: PacApellidos,

                  decoration: InputDecoration(label: Text('apellidos')),
                ),

                TextFormField(
                  controller: PacIdentificacion,

                  decoration: InputDecoration(label: Text('identificacion')),
                ),

                TextFormField(
                  controller: PacFechaNacimiento,
                  decoration: InputDecoration(
                    label: Text('Fecha de nacimiento'),
                    hintText: 'YYYY-MM-DD (Año-Mes-Día)',
                    helperText: 'Formato: 2023-10-21 (Año-Mes-Día)',
                    helperStyle: TextStyle(color: Colors.grey[600]),
                    prefixIcon: Icon(Icons.calendar_today),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.info_outline),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: Text('Formato de Fecha'),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('La fecha debe seguir el formato:'),
                                  SizedBox(height: 10),
                                  Text(
                                    'YYYY-MM-DD',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Text('Donde:'),
                                  Text('• YYYY = Año (4 dígitos)'),
                                  Text('• MM = Mes (2 dígitos)'),
                                  Text('• DD = Día (2 dígitos)'),
                                  SizedBox(height: 10),
                                  Text('Ejemplo: 2023-10-21'),
                                ],
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: Text('Entendido'),
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  ),
                  keyboardType: TextInputType.datetime,
                  onTap: () async {
                    // Prevent keyboard from appearing
                    FocusScope.of(context).requestFocus(new FocusNode());

                    // Show date picker
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                    );

                    if (picked != null) {
                      // Format date as YYYY-MM-DD
                      String formattedDate =
                          "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
                      PacFechaNacimiento.text = formattedDate;
                    }
                  },
                ),

                TextFormField(
                  controller: PacSexo,
                  decoration: InputDecoration(label: Text('sexo')),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () async {
                        try {
                          await registradatos(
                            PacNombres.text,
                            PacApellidos.text,
                            PacIdentificacion.text,
                            PacFechaNacimiento.text,
                            PacSexo.text,
                          );
                          // Mostrar diálogo de éxito
                          await showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: const Text('¡Éxito!'),
                                content: const Text(
                                  'El paciente ha sido registrado correctamente.',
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
                                'Paciente registrado exitosamente',
                                style: TextStyle(fontSize: 16),
                              ),
                              backgroundColor: Colors.green,
                              duration: Duration(seconds: 4),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );

                          // Cerrar el formulario
                          Navigator.pop(context);
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Error al registrar paciente: $e'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),
                        backgroundColor: Colors.blue,
                      ),
                      child: const Text('Registrar Paciente'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ConsultaPaciente(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),
                        backgroundColor: Colors.green,
                      ),
                      child: const Text('Ver Paciente'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

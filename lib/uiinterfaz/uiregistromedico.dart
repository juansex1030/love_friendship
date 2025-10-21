import 'package:flutter/material.dart';

// ASUME que la función registrarMedico está importada/disponible aquí.
import '../api/registromedico.dart';

class RegistroMedicoScreen extends StatefulWidget {
  const RegistroMedicoScreen({super.key});

  @override
  State<RegistroMedicoScreen> createState() => _RegistroMedicoScreenState();
}

class _RegistroMedicoScreenState extends State<RegistroMedicoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _identificacionController = TextEditingController();
  final _nombresController = TextEditingController();
  final _apellidosController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _identificacionController.dispose();
    _nombresController.dispose();
    _apellidosController.dispose();
    super.dispose();
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        final Map<String, dynamic> result = await registrarMedico(
          _identificacionController.text,
          _nombresController.text,
          _apellidosController.text,
        );

        // Registro exitoso
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              result['message'] ?? 'Médico registrado exitosamente',
            ),
            backgroundColor: Colors.green,
          ),
        );

        // Limpiar formulario
        _identificacionController.clear();
        _nombresController.clear();
        _apellidosController.clear();
      } catch (e) {
        // Error de registro o conexión
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString().replaceAll('Exception: ', '')),
            backgroundColor: Colors.red,
          ),
        );
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Médico'),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Campo Identificación
              TextFormField(
                controller: _identificacionController,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(
                  labelText: 'Identificación del Médico',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.credit_card),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese la identificación';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Campo Nombres
              TextFormField(
                controller: _nombresController,
                decoration: const InputDecoration(
                  labelText: 'Nombres',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese los nombres del médico';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Campo Apellidos
              TextFormField(
                controller: _apellidosController,
                decoration: const InputDecoration(
                  labelText: 'Apellidos',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese los apellidos del médico';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),

              // Botón de Registro
              ElevatedButton(
                onPressed: _isLoading ? null : _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        'Registrar Médico',
                        style: TextStyle(fontSize: 18),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../api/consultapaciente.dart';

class ConsultaPaciente extends StatefulWidget {
  @override
  _ConsultaPacienteState createState() => _ConsultaPacienteState();
}

class _ConsultaPacienteState extends State<ConsultaPaciente> {
  final _identificacionController = TextEditingController();
  Map<String, dynamic>? _pacienteData;
  bool _isLoading = false;
  String? _error;

  Future<void> _buscarPaciente() async {
    // Validar que la identificación no esté vacía
    if (_identificacionController.text.isEmpty) {
      setState(() {
        _error = 'Por favor ingrese una identificación';
        _pacienteData = null;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
      _pacienteData = null;
    });

    print('Buscando paciente con ID: ${_identificacionController.text}');

    try {
      final datos = await consultarPaciente(_identificacionController.text);
      setState(() {
        _pacienteData = datos;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Consulta de Paciente')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _identificacionController,
                    decoration: InputDecoration(
                      labelText: 'Identificación del Paciente',
                      hintText: 'Ingrese la identificación',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _buscarPaciente,
                  child: Text('Buscar'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            if (_isLoading)
              CircularProgressIndicator()
            else if (_error != null)
              Text(_error!, style: TextStyle(color: Colors.red))
            else if (_pacienteData != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInfoRow('Nombres', _pacienteData!['PacNombres']),
                      _buildInfoRow(
                        'Apellidos',
                        _pacienteData!['PacApellidos'],
                      ),
                      _buildInfoRow(
                        'Identificación',
                        _pacienteData!['PacIdentificacion'],
                      ),
                      _buildInfoRow(
                        'Fecha de Nacimiento',
                        _pacienteData!['PacFechaNacimiento'],
                      ),
                      _buildInfoRow('Sexo', _pacienteData!['PacSexo']),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label: ', style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value ?? 'No disponible')),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _identificacionController.dispose();
    super.dispose();
  }
}

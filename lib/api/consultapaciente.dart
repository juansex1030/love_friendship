import 'package:http/http.dart' as http;
import 'dart:convert';

Future<Map<String, dynamic>> consultarPaciente(String identificacion) async {
  if (identificacion.isEmpty) {
    throw Exception('La identificación es requerida');
  }

  final direccion = Uri.parse(
    "http://localhost:5030/api_consulta_pacientes?PacIdentificacion=$identificacion",
  );

  print('Intentando conectar a: $direccion');

  try {
    print('Consultando paciente con ID: $identificacion');

    final respuesta = await http
        .get(
          direccion,
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        )
        .timeout(
          Duration(seconds: 10),
          onTimeout: () {
            throw Exception(
              'Tiempo de espera agotado. Verifica que el servidor esté activo en el puerto 5030',
            );
          },
        );

    print('Status Code: ${respuesta.statusCode}');
    print('Response Body: ${respuesta.body}');

    if (respuesta.statusCode == 200) {
      final responseData = json.decode(respuesta.body);

      // Si la respuesta es una lista
      if (responseData is List) {
        if (responseData.isEmpty) {
          throw Exception('No se encontró el paciente');
        }
        // Buscar el paciente con la identificación específica
        final paciente = responseData.firstWhere(
          (p) => p['PacIdentificacion'].toString() == identificacion,
          orElse: () => null,
        );

        if (paciente != null) {
          return Map<String, dynamic>.from(paciente);
        }
      }

      // Si la respuesta es un objeto individual
      if (responseData is Map<String, dynamic>) {
        if (responseData['PacIdentificacion'].toString() == identificacion) {
          return responseData;
        }
      }

      throw Exception(
        'No se encontró el paciente con la identificación proporcionada',
      );
    } else {
      throw Exception(
        'Error al consultar el paciente: ${respuesta.statusCode} - ${respuesta.body}',
      );
    }
  } catch (e) {
    print('Error en la consulta: $e');
    throw Exception('Error al consultar el paciente: $e');
  }
}

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async'; // Necesario para el timeout

Future<Map<String, dynamic>> registrarMedico(
  String MedIdentificacion,
  String MedNombres,
  String MedApellidos,
) async {
  // --- 1. Validaciones ---
  if (MedIdentificacion.isEmpty || MedNombres.isEmpty || MedApellidos.isEmpty) {
    throw Exception(
      'Todos los campos de identificación, nombres y apellidos son obligatorios',
    );
  }

  // --- 2. Preparación de la Petición ---
  // ASUME que la ruta para registrar médicos es:
  final direccion = Uri.parse("http://localhost:5030/api_registro_medico");

  final data = {
    "MedIdentificacion": MedIdentificacion,
    "MedNombres": MedNombres,
    "MedApellidos": MedApellidos,
  };

  try {
    print('Intentando conectar a: $direccion');
    print('Datos a enviar: $data');

    final respuesta = await http
        .post(
          direccion,
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          body: json.encode(data),
        )
        .timeout(
          const Duration(seconds: 10),
          onTimeout: () {
            throw Exception(
              'Tiempo de espera agotado. Verifica que el servidor esté corriendo en $direccion',
            );
          },
        );

    print('Status Code: ${respuesta.statusCode}');
    print('Response Body: ${respuesta.body}');

    // --- 3. Manejo de la Respuesta ---
    if (respuesta.statusCode == 201 || respuesta.statusCode == 200) {
      try {
        // Intenta decodificar la respuesta si el servidor envía JSON
        return json.decode(respuesta.body);
      } catch (e) {
        // Si no envía JSON (ej. solo un texto), devuelve un mensaje por defecto
        return {'message': 'Médico registrado exitosamente'};
      }
    } else {
      // Manejar otros códigos de estado (400, 500, etc.)
      throw Exception(
        'Error al registrar médico. Código: ${respuesta.statusCode}, Mensaje: ${respuesta.body}',
      );
    }
  } catch (e) {
    print('Error en la petición: $e');
    if (e.toString().contains('SocketException')) {
      throw Exception(
        'No se pudo conectar al servidor. Verifica que el servidor esté corriendo en $direccion y que la URL sea accesible.',
      );
    }
    throw Exception('Error de conexión: $e');
  }
}

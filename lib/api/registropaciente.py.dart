import 'package:http/http.dart' as http;
import 'dart:convert';

Future<Map<String, dynamic>> registradatos(
  String PacNombres,
  String PacApellidos,
  String PacIdentificacion,
  String PacFechaNacimiento,
  String PacSexo,
) async {
  // Validar campos vacíos
  if (PacNombres.isEmpty ||
      PacApellidos.isEmpty ||
      PacIdentificacion.isEmpty ||
      PacFechaNacimiento.isEmpty ||
      PacSexo.isEmpty) {
    throw Exception('Todos los campos son obligatorios');
  }

  // Formatear la fecha si no está en el formato correcto
  DateTime fecha;
  try {
    fecha = DateTime.parse(PacFechaNacimiento);
  } catch (e) {
    throw Exception('Formato de fecha inválido. Use YYYY-MM-DD');
  }

  final formattedDate =
      "${fecha.year}-${fecha.month.toString().padLeft(2, '0')}-${fecha.day.toString().padLeft(2, '0')}";

  // Usando la ruta correcta del API
  final direccion = Uri.parse("http://localhost:5030/api_registro_paciente");

  final data = {
    "PacNombres": PacNombres,
    "PacApellidos": PacApellidos,
    "PacIdentificacion": PacIdentificacion,
    "PacFechaNacimiento": formattedDate,
    "PacSexo": PacSexo,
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
          Duration(seconds: 10),
          onTimeout: () {
            throw Exception(
              'Tiempo de espera agotado. Verifica que el servidor esté corriendo en $direccion',
            );
          },
        );

    print('Status Code: ${respuesta.statusCode}');
    print('Response Body: ${respuesta.body}');

    if (respuesta.statusCode == 201 || respuesta.statusCode == 200) {
      // Intenta decodificar la respuesta
      try {
        return json.decode(respuesta.body);
      } catch (e) {
        return {'message': 'Paciente registrado exitosamente'};
      }
    } else {
      throw Exception(
        'Error al registrar paciente. Código: ${respuesta.statusCode}, Mensaje: ${respuesta.body}',
      );
    }
  } catch (e) {
    print('Error en la petición: $e');
    if (e.toString().contains('SocketException')) {
      throw Exception(
        'No se pudo conectar al servidor. Verifica que el servidor esté corriendo en $direccion y que estés conectado a la red correcta.',
      );
    }
    throw Exception('Error de conexión: $e');
  }
}

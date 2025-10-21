import 'package:http/http.dart' as http;
import 'dart:convert';

Future registrarConsultorio(
  String ConNumero,
  String ConNombre,
  String ConUbicacion,
) async {
  if (ConNumero.isEmpty || ConNombre.isEmpty || ConUbicacion.isEmpty) {
    throw Exception('Todos los campos son obligatorios');
  }

  final direccion = Uri.parse("http://localhost:5030/api_registro_consultorio");

  final data = {
    "ConNumero": ConNumero,
    "ConNombre": ConNombre,
    "ConUbicacion": ConUbicacion,
  };

  try {
    print('Intentando registrar consultorio: $data');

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
              'Tiempo de espera agotado. Verifica que el servidor esté activo.',
            );
          },
        );

    print('Código de estado: ${respuesta.statusCode}');
    print('Respuesta: ${respuesta.body}');

    if (respuesta.statusCode == 201 || respuesta.statusCode == 200) {
      return json.decode(respuesta.body);
    } else {
      throw Exception('Error al registrar consultorio: ${respuesta.body}');
    }
  } catch (e) {
    print('Error en el registro: $e');
    throw Exception('Error al registrar consultorio: $e');
  }
}

import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:http/http.dart' as http;

Future<List<amor>> buscaramor3() async {
  final direccion = Uri.parse("http://127.0.0.1:5030/api_consulta_pacientes");

  final respuesta = await http.get(direccion);

  return compute(pasarInfo, respuesta.body);
}

List<amor> pasarInfo(String respuesta) {
  final pasar = json.decode(respuesta).cast<Map<String, dynamic>>();

  return pasar.map<amor>((json) => amor.fromJson(json)).toList();
}

class amor {
  final PacApellidos;

  final PacFechaNacimiento;

  final PacIdentificacion;

  final PacNombres;

  final PacSexo;

  amor({
    this.PacApellidos,
    this.PacFechaNacimiento,
    this.PacIdentificacion,
    this.PacNombres,
    this.PacSexo,
  });

  factory amor.fromJson(Map<String, dynamic> json) {
    return amor(
      PacApellidos: json["PacApellidos"],
      PacFechaNacimiento: json["PacFechaNacimiento"],
      PacIdentificacion: json["PacIdentificacion"],
      PacNombres: json["PacNombres"],
      PacSexo: json["PacSexo"],
    );
  }
}

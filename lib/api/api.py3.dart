import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:http/http.dart' as http;

Future<List<amor>> buscaramor5() async {
  final direccion = Uri.parse("http://127.0.0.1:5030/api_consulta_medicos");

  final respuesta = await http.get(direccion);

  return compute(pasarInfo, respuesta.body);
}

List<amor> pasarInfo(String respuesta) {
  final pasar = json.decode(respuesta).cast<Map<String, dynamic>>();

  return pasar.map<amor>((json) => amor.fromJson(json)).toList();
}

class amor {
  final MedApellidos;

  final MedIdentificacion;

  final MedNombres;

  amor({this.MedApellidos, this.MedIdentificacion, this.MedNombres});

  factory amor.fromJson(Map<String, dynamic> json) {
    return amor(
      MedApellidos: json["MedApellidos"],
      MedIdentificacion: json["MedIdentificacion"],
      MedNombres: json["MedNombres"],
    );
  }
}

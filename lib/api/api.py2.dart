import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:http/http.dart' as http;

Future<List<amor>> buscaramor4() async {
  final direccion = Uri.parse(
    "http://127.0.0.1:5030/api_consulta_consultorios",
  );

  final respuesta = await http.get(direccion);

  return compute(pasarInfo, respuesta.body);
}

List<amor> pasarInfo(String respuesta) {
  final pasar = json.decode(respuesta).cast<Map<String, dynamic>>();

  return pasar.map<amor>((json) => amor.fromJson(json)).toList();
}

class amor {
  final ConNombre;

  final ConNumero;

  final ConUbicacion;

  amor({this.ConNombre, this.ConNumero, this.ConUbicacion});

  factory amor.fromJson(Map<String, dynamic> json) {
    return amor(
      ConNombre: json["ConNombre"],
      ConNumero: json["ConNumero"],
      ConUbicacion: json["ConUbicacion"],
    );
  }
}

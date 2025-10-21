import 'package:flutter/material.dart';
import 'package:love_friendship/api/api.py.dart';

class api {
  adso(BuildContext context) {
    return buscaramor3().then((r) {
      showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: Text("api adso")),
            body: ListView.builder(
              itemCount: r.length,
              itemBuilder: (BuildContext context, int i) {
                return Card(
                  child: Column(
                    children: [
                      Text(r[i].PacApellidos),
                      Text(r[i].PacIdentificacion.toString()),
                      Text(r[i].PacNombres),
                      Text(r[i].PacSexo),
                    ],
                  ),
                );
              },
            ),
          );
        },
      );
    });
  }
}

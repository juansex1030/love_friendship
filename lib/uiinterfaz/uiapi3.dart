import 'package:flutter/material.dart';
import 'package:love_friendship/api/api.py3.dart';

class api3 {
  adso3(BuildContext context) {
    return buscaramor5().then((r) {
      showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: Text("api adso 3")),
            body: ListView.builder(
              itemCount: r.length,
              itemBuilder: (BuildContext context, int i) {
                return Card(
                  child: Column(
                    children: [
                      Text(r[i].MedApellidos),
                      Text(r[i].MedIdentificacion.toString()),
                      Text(r[i].MedNombres.toString()),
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

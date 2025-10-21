import 'package:flutter/material.dart';
import 'package:love_friendship/api/camistad2.dart';

class correo2 {
  mail(BuildContext context) {
    return buscarcorreo().then((r) {
      showModalBottomSheet(
        context: context,
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: Text("correos")),
            body: ListView.builder(
              itemCount: r.length,
              itemBuilder: (BuildContext context, int i) {
                return ListTile(
                  title: Text(r[i].name),
                  subtitle: Text(r[i].body),
                );
              },
            ),
          );
        },
      );
    });
  }
}

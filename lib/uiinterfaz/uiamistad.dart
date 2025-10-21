import 'package:flutter/material.dart';
import 'package:love_friendship/api/camistad.dart';

class juan {
  casadiegos(BuildContext context) {
    return buscaramor().then((r) {
      showModalBottomSheet(
        context: context,
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: Text("los amores de juan")),
            body: ListView.builder(
              itemCount: r.length,
              itemBuilder: (BuildContext context, int i) {
                return ListTile(
                  title: Text(r[i].title),
                  subtitle: Text(r[i].body),
                  trailing: Text(r[i].id.toString()),
                );
              },
            ),
          );
        },
      );
    });
  }
}

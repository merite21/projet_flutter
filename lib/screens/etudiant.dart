import 'package:flutter/material.dart';

class EtudiantPage extends StatelessWidget {
  final List<String> etudiants = [
    "Jean",
    "Paul",
    "Marie"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Etudiants")),
      body: ListView.builder(
        itemCount: etudiants.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(etudiants[index]),
          );
        },
      ),
    );
  }
}
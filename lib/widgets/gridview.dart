import 'package:flutter/material.dart';
import 'package:pertemuan6/models/film.dart';

Widget buildGridview() {
  Film bebas = Film();
  return GridView.builder(
    itemCount: bebas.dataFilm.length,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
    ),
    itemBuilder: (context, index) {
      final tampung = bebas.dataFilm[index];
      return Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: Image.network(tampung['poster']!)),
            Text(tampung['judul']!, textAlign: TextAlign.center),
          ],
        ),
      );
    },
  );
}

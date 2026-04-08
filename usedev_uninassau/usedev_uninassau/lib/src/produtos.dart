import 'package:flutter/material.dart';

class Produtos extends StatelessWidget {

  const Produtos({super.key,
    required this.nome,
    required this.url,
    required this.preco });

  final String nome;
  final String url;
  final String preco;

  Widget build(BuildContext context) {
    return Card(
      margin: .all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
      elevation: 5,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Image.network(
              url,
              height: 400,
              width: double.infinity,
              fit: .cover),
          Padding(padding: .symmetric(horizontal: 15, vertical: 10),
            child: Text(
              nome,
              style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 15
              ),
            ),
          ),
          Padding(padding: .symmetric(horizontal: 15, vertical: 10),
            child: Text(
              preco,
              style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 15
              ),
            ),
          ),
        ],
      ),
    );
  }
}

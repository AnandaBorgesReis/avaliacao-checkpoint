import 'package:flutter/material.dart';
import 'package:usedev_uninassau/banner.dart';
import 'package:usedev_uninassau/src/produtos.dart';
import 'package:usedev_uninassau/sessaoinscricao.dart';


class InitialScreen extends StatefulWidget {
  const InitialScreen({super.key});
  @override
  _InitialScreenState createState() => _InitialScreenState();
}

class _InitialScreenState extends State <InitialScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu_outlined, size: 40),
        title: Image.asset('assets/imagens/logo.png', height: 40,),
        centerTitle: true,
        actions: [
          Icon(Icons.person_outlined, size: 40),
          SizedBox(width: 10),
          Icon(Icons.shopping_cart_outlined, size: 40),
          SizedBox(width: 25),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          spacing: 20,
          crossAxisAlignment: .stretch,
          children: [
            HeroBanner(),

        Text(
          'Promos Especiais',
          textAlign: .center,
          style: TextStyle(
              fontFamily: 'Orbitron',
              fontWeight: .bold,
              fontSize: 20
          ),
        ),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 6,
                itemBuilder: (context, int index) => Produtos(
                    nome: 'Produto 0$index',
                    url: 'https://placehold.co/400x400.png',
                    preco: '10$index,00'
                ),
            ),
          Sessaoinscricao()
      ],
        ),
      ),
    );
  }
}


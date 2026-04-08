import 'package:flutter/material.dart';
class HeroBanner extends StatelessWidget {
  const HeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(decoration: BoxDecoration(
      image: DecorationImage(
        image: AssetImage('assets/imagens/Banner.png'),
        fit: .cover,
      ),
    ),
      child: SizedBox(
        width: double.infinity,

        child: Padding(padding: const EdgeInsetsGeometry.symmetric(vertical: 20),
          child: Column(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
            height: 450,
              width: 350,
          child: Image.asset('assets/imagens/hero.png'),
        ),
        SizedBox(height: 20),
        Text('Hora de abraçar seu',
          style: TextStyle(color: Color(0xFFFF55DF),
            fontFamily: 'Orbitron',
            fontWeight: .bold,
            fontSize: 30,
          ),
        ),
            Text('seu lado geek!',
              style: TextStyle(color: Color(0xFF8FFF24),
              fontFamily: 'Orbitron',
              fontWeight: .bold,
              fontSize: 30,
              ),
            ),
            ElevatedButton(onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF780BF7),
                padding: .symmetric(horizontal: 20, vertical: 20),
              ),
              child: Text(
                'Ver categorias!',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
            ),
    ],
    ),
        ),
      ),
    );
  }
}
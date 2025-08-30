import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../widgets/my_box.dart';
import '../widgets/my_tile.dart';

// Asegurándonos de que esta clase se llame MobileScaffold
class MobileScaffold extends StatefulWidget {
  const MobileScaffold({Key? key}) : super(key: key);

  @override
  State<MobileScaffold> createState() => _MobileScaffoldState();
}

class _MobileScaffoldState extends State<MobileScaffold> {
  final List<String> productImages = [
    'assets/images/producto1.png',
    'assets/images/producto2.png',
    'assets/images/producto3.png',
    'assets/images/producto4.png',
  ];

  final List<Map<String, String>> products = [
    {
      'name': 'Clásica Cremosa',
      'description': 'La tradicional mantequilla de maní suave y deliciosa.',
    },
    {
      'name': 'Salsa Picante',
      'description': 'Salsa picante gourmet y artesanal hecha con chile habanero rojo.',
    },
    {
      'name': 'Chocolate Tartaruga',
      'description': 'Una exquisita barra de chocolate al 40% de cacao',
    },
    {
      'name': 'Fibra en Polvo',
      'description':
          'Un suplemento de fibra natural para mejorar la digestión y la salud intestinal.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: defaultBackgroundColor,
      appBar: myAppBar,
      drawer: myDrawer,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: SizedBox(
                width: double.infinity,
                child: GridView.builder(
                  itemCount: 4,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2),
                  itemBuilder: (context, index) {
                    return MyBox(imagePath: productImages[index]);
                  },
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return MyTile(
                    imagePath: productImages[index],
                    title: product['name']!,
                    subtitle: product['description']!,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
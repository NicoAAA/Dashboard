import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../widgets/my_box.dart';
import '../widgets/my_tile.dart';

class DesktopScaffold extends StatefulWidget {
  const DesktopScaffold({Key? key}) : super(key: key);

  @override
  State<DesktopScaffold> createState() => _DesktopScaffoldState();
}

class _DesktopScaffoldState extends State<DesktopScaffold> {
  // Datos de los productos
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
      'description': 'Salsa picante gourmet y artesanal con chile habanero.',
    },
    {
      'name': 'Chocolate Tartaruga',
      'description': 'Una exquisita barra de chocolate al 40% de cacao.',
    },
    {
      'name': 'Fibra en Polvo',
      'description': 'Suplemento de fibra natural para mejorar la digestión.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: defaultBackgroundColor,
      appBar: myAppBar,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            myDrawer,
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  AspectRatio(
                    aspectRatio: 4,
                    child: SizedBox(
                      width: double.infinity,
                      child: GridView.builder(
                        itemCount: 4,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 4),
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
                        // Usando los nuevos parámetros 'title' y 'subtitle'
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
            Expanded(
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 400,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset('assets/images/anuncio1.png', fit: BoxFit.cover),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset('assets/images/anuncio2.png', fit: BoxFit.cover),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
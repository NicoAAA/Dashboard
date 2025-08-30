import 'package:flutter/material.dart';

var defaultBackgroundColor = Color(0xFFE6E5E1);
var appBarColor = Color(0xFFFF9721);
var tilePadding = const EdgeInsets.only(left: 8.0, right: 8, top: 8);

var myAppBar = AppBar(
  backgroundColor: appBarColor,
  // Aquí aplicamos el estilo al texto
  title: const Text(
    'Portafolio de Productos',
    style: TextStyle(
      color: Color(0xFFF7F6F2),      // Color del texto: blanco
      fontWeight: FontWeight.bold, // Estilo de la fuente: negrilla
    ),
  ),
  centerTitle: false,
  actions: [
    IconButton(
      icon: const Icon(Icons.search, color: Colors.white),
      onPressed: () {
        // Acción del botón de búsqueda
      },
    ),
  ],
);

var drawerTextColor = TextStyle(
  color: Color(0xFF3D4252),
);

var myDrawer = Drawer(
  backgroundColor: Colors.grey[300],
  elevation: 0,
  child: ListView(
    padding: EdgeInsets.zero,
    children: [
      const DrawerHeader(
        child: CircleAvatar(
          radius: 30,
          backgroundImage: AssetImage('assets/images/perfil.png'), // Reto: Foto circular
        ),

      ),
      Padding(
        padding: tilePadding,
        child: ListTile(
          leading: Icon(
            Icons.home,
            color: appBarColor, // <-- ¡Listo!
          ),
          title: Text(
            'DASHBOARD',
            style: drawerTextColor,
          ),
        ),
      ),
      Padding(
        padding: tilePadding,
        child: ListTile(
          leading: 
            Icon(
              Icons.settings,
              color: appBarColor, // <-- ¡Listo!
            ),
          title: Text(
            'SETTINGS',
            style: drawerTextColor,
          ),
        ),
      ),
      Padding(
        padding: tilePadding,
        child: ListTile(
          leading: 
            Icon(
              Icons.info,
              color: appBarColor, // <-- ¡Listo!
            ),
          title: Text(
            'ABOUT',
            style: drawerTextColor,
          ),
        ),
      ),
      Padding(
        padding: tilePadding,
        child: ListTile(
          leading: 
            Icon(
              Icons.logout,
              color: appBarColor, // <-- ¡Listo!
            ),
          title: Text(
            'LOGOUT',
            style: drawerTextColor,
          ),
        ),
      ),
    ],
  ),
);
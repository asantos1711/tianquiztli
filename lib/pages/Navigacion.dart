import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Necesario para SystemNavigator.pop()
import 'package:icons_flutter/icons_flutter.dart';
import 'package:tianquiztli/colores.dart';
import 'package:tianquiztli/pages/catalogo/catalogoPrincipal.dart';
import 'package:tianquiztli/pages/mensajes/mesajes.dart';
import 'package:tianquiztli/pages/ventas/productos/productos.dart';

void main() => runApp(const Navegacion());

class Navegacion extends StatelessWidget {
  const Navegacion({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BottomNavigationBarExample(),
    );
  }
}

class BottomNavigationBarExample extends StatefulWidget {
  const BottomNavigationBarExample({super.key});

  @override
  State<BottomNavigationBarExample> createState() => _BottomNavigationBarExampleState();
}

class _BottomNavigationBarExampleState extends State<BottomNavigationBarExample> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    CatalogoPrincipal(),
    CatalogoPrincipal(),
    CatalogoPrincipal(),
    PantallaMensajes(),
    ProductosPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Función limpia para mostrar el modal
  Future<bool> _mostrarDialogoSalir() async {
    final resultado = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('¿Salir de la aplicación?'),
          content: const Text('¿Estás seguro de que deseas salir de Tianquiztli?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancelar', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFA6480B),
              ),
              child: const Text('Salir', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
    // Si el usuario toca fuera del modal, retorna null, por lo que devolvemos false
    return resultado ?? false; 
  }

  Scaffold _buildScaffold() {
    return Scaffold(
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // Mantiene la barra estable
        selectedFontSize: 0.0,
        unselectedFontSize: 0.0,
        currentIndex: _selectedIndex,
        selectedItemColor: Colores.Cafe_claro,
        onTap: _onItemTapped,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Image.asset('assets/navigateIcons/inicio.png', width: 26, height: 26),
            activeIcon: Image.asset('assets/navigateIcons/inicio_relleno.png', width: 36, height: 36),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset('assets/navigateIcons/mapa.png', width: 26, height: 26),
            activeIcon: Image.asset('assets/navigateIcons/mapa_relleno.png', width: 36, height: 36),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset('assets/navigateIcons/corazon.png', width: 26, height: 26),
            activeIcon: Image.asset('assets/navigateIcons/corazon_relleno.png', width: 36, height: 36),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset('assets/navigateIcons/mensaje.png', width: 26, height: 26),
            activeIcon: Image.asset('assets/navigateIcons/mensaje_relleno.png', width: 36, height: 36),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset('assets/navigateIcons/venta.png', width: 26, height: 26),
            activeIcon: Image.asset('assets/navigateIcons/venta_relleno.png', width: 36, height: 36),
            label: '',
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // Bloquea la salida nativa automática
      onPopInvoked: (didPop) async {
        // Si ya logró hacer pop (cosa que no debería por el canPop: false), no hacemos nada
        if (didPop) return;

        // Si no está en el tab 0 (Inicio), lo regresamos al Inicio
        if (_selectedIndex != 0) {
          setState(() {
            _selectedIndex = 0;
          });
          return;
        }

        // Si ya está en el Inicio, mostramos el modal directamente (sin Future.delayed)
        final bool deberiaSalir = await _mostrarDialogoSalir();

        if (deberiaSalir) {
          SystemNavigator.pop(); // Cierra la app de forma segura
        }
      },
      child: _buildScaffold(),
    );
  }
}
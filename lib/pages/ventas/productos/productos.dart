import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tianquiztli/colores.dart';
import 'package:tianquiztli/pages/detalleProducto/detalleProducto.dart';
import 'package:tianquiztli/pages/ventas/productos/nuevoProducto.dart';

class ProductoItem {
  final String nombre;
  final double precio;
  final String estado;
  final String imagen;

  const ProductoItem({
    required this.nombre,
    required this.precio,
    required this.estado,
    required this.imagen,
  });
}

class ProductosPage extends StatelessWidget {
  const ProductosPage({super.key});

  static const List<ProductoItem> _productos = [
    ProductoItem(
      nombre: 'Zapato artesanal',
      precio: 1299.00,
      estado: 'Disponible',
      imagen: 'assets/images/zapato.jpeg',
    ),
    ProductoItem(
      nombre: 'Cartera de cuero',
      precio: 899.50,
      estado: 'En stock',
      imagen: 'assets/images/iconApp.jpeg',
    ),
    ProductoItem(
      nombre: 'Blusa bordada',
      precio: 549.00,
      estado: 'Próximamente',
      imagen: 'assets/images/zapato.jpeg',
    ),
    ProductoItem(
      nombre: 'Cartera de cuero',
      precio: 899.50,
      estado: 'En stock',
      imagen: 'assets/images/iconApp.jpeg',
    ),
    ProductoItem(
      nombre: 'Blusa bordada',
      precio: 549.00,
      estado: 'Próximamente',
      imagen: 'assets/images/zapato.jpeg',
    ),
    ProductoItem(
      nombre: 'Cartera de cuero',
      precio: 899.50,
      estado: 'En stock',
      imagen: 'assets/images/iconApp.jpeg',
    ),
    ProductoItem(
      nombre: 'Blusa bordada',
      precio: 549.00,
      estado: 'Próximamente',
      imagen: 'assets/images/zapato.jpeg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Productos',
          style: GoogleFonts.montserrat(
            fontWeight: FontWeight.w700,
            fontSize: 20,
            color: Colors.black,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 250, 245, 239),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButton: ElevatedButton.icon(
        onPressed: () {
          

          Navigator.push(context, MaterialPageRoute(builder:  (context) => const NuevoProducto()));
        },
        icon: const Icon(Icons.add, size: 22),
        label: const Text(
          'Crear nuevo',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(
            0xFFAC400B,
          ), // Tu color principal (naranja/marrón)
          foregroundColor: Colors.white, // Color del texto y el ícono
          elevation: 3, // Le da una ligera sombra
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              8,
            ), // Bordes suavemente redondeados
          ),
        ),
      ),
      body: Container(
        color: const Color.fromARGB(255, 250, 245, 239),
        child: ListView.separated(
          padding: const EdgeInsets.only(bottom: 90),
          itemCount: _productos.length,

          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final producto = _productos[index];
            return _ProductoCard(producto: producto);
          },
        ),
      ),
    );
  }
}

class _ProductoCard extends StatelessWidget {
  final ProductoItem producto;

  const _ProductoCard({required this.producto});

  @override
  Widget build(BuildContext context) {
    final estadoColor = _obtenerColorEstado(producto.estado);

    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colores.Color_pildora, width: 1.2),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetalleProductoPage(producto: producto),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  producto.imagen,
                  width: 90,
                  height: 90,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      producto.nombre,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colores.Cafe_obscuro,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '\$${producto.precio.toStringAsFixed(2)}',
                      style: GoogleFonts.montserrat(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colores.Color_precio,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: estadoColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: estadoColor.withOpacity(0.35),
                        ),
                      ),
                      child: Text(
                        producto.estado,
                        style: TextStyle(
                          color: estadoColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colores.Color_label),
            ],
          ),
        ),
      ),
    );
  }

  Color _obtenerColorEstado(String estado) {
    switch (estado.toLowerCase()) {
      case 'disponible':
        return Colores.Color_nombre_producto;
      case 'en stock':
        return Colores.Color_nombre_producto;
      case 'próximamente':
        return Colores.Color_precio;
      default:
        return Colores.Color_precio;
    }
  }
}

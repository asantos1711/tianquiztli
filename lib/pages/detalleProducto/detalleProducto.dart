
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tianquiztli/colores.dart';
import 'package:tianquiztli/pages/ventas/productos/productos.dart';

class DetalleProductoPage extends StatelessWidget {
  final ProductoItem producto;

  const DetalleProductoPage({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colores.Cafe_obscuro),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(producto.nombre,
            style: GoogleFonts.montserrat(
              fontWeight: FontWeight.w700,
              fontSize: 20,
              color: Colors.black
            ),
          ),
        backgroundColor: Colores.Color_pildora,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                producto.imagen,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              producto.nombre,
              style: GoogleFonts.montserrat(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colores.Cafe_obscuro,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '\$${producto.precio.toStringAsFixed(2)}',
              style: GoogleFonts.montserrat(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colores.Color_precio,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colores.Color_pildora,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                producto.estado,
                style: TextStyle(
                  color: Colores.Cafe_obscuro,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Lore ipsum dolor sit amet, consectetur adipiscing elit.',
              style: TextStyle(fontSize: 16, color: Colores.Cafe_claro),
            ),
          ],
        ),
      ),
    );
  }
}
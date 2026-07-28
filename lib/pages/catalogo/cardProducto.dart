import 'package:flutter/material.dart';
import 'package:tianquiztli/colores.dart';
import 'package:google_fonts/google_fonts.dart';

class CardProducto extends StatefulWidget {
  const CardProducto({super.key});

  @override
  State<CardProducto> createState() => _CardProductoState();
}

class _CardProductoState extends State<CardProducto> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20)),
        color: Colors.white,
        border: Border.all(color: Color.fromARGB(255, 88, 81, 35), width: 2),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ImagenProducto('assets/images/zapato.jpeg'),
          CuerpoTarjeta(),
        ],
      ),
    );
  }

  Widget CuerpoTarjeta() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              pildoraMarca('Nike'),
              IconButton(padding: EdgeInsets.zero,
                style: ButtonStyle(
                  // maximumSize: WidgetStateProperty.all(Size(30, 30))
                ),
                onPressed: () {}, icon: Icon(Icons.favorite_border, color: Colores.Rojo)),
            ],
          ),
          SizedBox(height: 5),

          Text(
            'Nombre del Producto',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colores.Color_nombre_producto,
            ),
          ),

          SizedBox(height: 5),

          Text(
            '\$1999.80',
            style: GoogleFonts.montserrat(
              color: Colores.Color_precio,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 5),

          pildoraColorTalla('Rojo', 'Talla 9'),

          SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget pildoraMarca(String texto) {
    return Container(
      decoration: BoxDecoration(
        color: Colores.Color_pildora,
        borderRadius: BorderRadius.circular(50),
      ),

      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Text(
        texto,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: Colores.Cafe_obscuro,
        ),
      ),
    );
  }

  Widget pildoraColorTalla(String color, String talla) {
    return Container(
      decoration: BoxDecoration(
        color: Colores.Color_pildora,
        borderRadius: BorderRadius.circular(50),
      ),

      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            children: [
              Text(
                "Color:",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colores.Color_label,
                ),
              ),
              SizedBox(width: 5),
              Text(
                color,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colores.Cafe_obscuro,
                ),
              ),
            ],
          ),
          SizedBox(width: 10),
          Row(
            children: [
              Text(
                "Talla:",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colores.Color_label,
                ),
              ),
              SizedBox(width: 5),
              Text(
                talla,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colores.Cafe_obscuro,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget ImagenProducto(String ruta) {
    return SizedBox(
      width: double.infinity,
      height: 250,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18.0),
            child: Image.asset(ruta, fit: BoxFit.cover),
          ),
          Positioned(
            bottom: 10,
            right: 5,
            child: Container(

              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: const Color.fromARGB(125, 0, 0, 0),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Text(
                "Recien Agregado",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colores.Texto_recien,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

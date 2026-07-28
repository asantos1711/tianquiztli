import 'package:flutter/material.dart';

class NuevoProducto extends StatefulWidget {
  const NuevoProducto({super.key});

  @override
  State<NuevoProducto> createState() => _NuevoProductoState();
}

class _NuevoProductoState extends State<NuevoProducto> {
  // Paleta de colores basada en la imagen
  final Color colorTextoPrincipal = const Color(0xFF3E1F0F); // Marrón oscuro
  final Color colorAsterisco = const Color(0xFFA13214); // Rojo oscuro/Marrón
  final Color colorGrisTexto = const Color(0xFF7A7068); // Gris pardo
  final Color colorBotonSecundarioFondo = const Color(0xFFF7CBB0);
  final Color colorBotonPrimarioFondo = const Color(0xFFA6480B);
  final Color colorBordeLinea = const Color(0xFFD3B6A6);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // SafeArea ayuda a que el contenido no choque con el notch o barra de estado
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 20.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Título
                    Text(
                      '¿Qué venderemos hoy?',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: colorTextoPrincipal,
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Campos de texto
                    _construirCampoTexto(
                      'Nombre de producto',
                      obligatorio: true,
                    ),
                    const SizedBox(height: 15),
                    _construirCampoTexto(
                      'Descripción',
                      obligatorio: false,
                      maxLines: 2,
                    ),
                    const SizedBox(height: 15),

                    // Selectores modales
                    _construirSelector('Género'),
                    _construirSelector('Categoría'),
                    _construirSelector('Subcategoría'),
                    _construirSelector('Marca'),
                    _construirSelector('Estado'),
                    _construirSelector('Color'),
                    _construirSelector('Talla'),

                    // El precio en la imagen no tiene flecha, asumo que es un input
                    _construirCampoTexto(
                      'Precio',
                      obligatorio: true,
                      esNumerico: true,
                    ),
                    const SizedBox(height: 25),

                    // Sección de fotos
                    _construirTextoEtiqueta('Fotos', obligatorio: true),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _construirCajaFoto(),
                        _construirCajaFoto(),
                        _construirCajaFoto(),
                      ],
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),

            // Botones inferiores fijos
            _construirBotonesInferiores(context),
          ],
        ),
      ),
    );
  }

  /// Construye los inputs normales de texto (Nombre, Descripción, Precio)
  Widget _construirCampoTexto(
    String titulo, {
    bool obligatorio = false,
    int maxLines = 1,
    bool esNumerico = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _construirTextoEtiqueta(titulo, obligatorio: obligatorio),
        TextField(
          maxLines: maxLines,
          keyboardType: esNumerico ? TextInputType.number : TextInputType.text,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: 8),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: colorBordeLinea, width: 2),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: colorBotonPrimarioFondo, width: 2),
            ),
          ),
        ),
      ],
    );
  }

  /// Construye los selectores que abren un modal
  Widget _construirSelector(String titulo) {
    return InkWell(
      onTap: () => _mostrarModalSelector(titulo),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: colorBordeLinea, width: 2)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _construirTextoEtiqueta(titulo, obligatorio: true),
            // Círculo marrón con flecha blanca
            Container(
              decoration: BoxDecoration(
                color: const Color(
                  0xFF634A3C,
                ), // Marrón grisáceo oscuro de la imagen
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(2),
              child: const Icon(
                Icons.chevron_right,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Construye la etiqueta combinando el asterisco rojo y el texto gris
  Widget _construirTextoEtiqueta(String texto, {bool obligatorio = false}) {
    return RichText(
      text: TextSpan(
        children: [
          if (obligatorio)
            TextSpan(
              text: '* ',
              style: TextStyle(
                color: colorAsterisco,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          TextSpan(
            text: texto,
            style: TextStyle(
              color: colorGrisTexto,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  /// Construye las cajas de imágenes con el ícono y el borde redondeado
  Widget _construirCajaFoto() {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade400, width: 1.5),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Icono principal de imagen
          Icon(Icons.image_outlined, size: 50, color: Colors.grey.shade600),
          // Icono de "más" en la esquina superior derecha
          Positioned(
            top: 5,
            right: 5,
            child: Icon(Icons.add, size: 24, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  /// Construye la fila de botones en la parte inferior
  Widget _construirBotonesInferiores(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          // Botón Regresar
          Expanded(
            child: ElevatedButton(
              onPressed: _mostrarModalRegresar,
              style: ElevatedButton.styleFrom(
                backgroundColor: colorBotonSecundarioFondo,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(color: colorBotonPrimarioFondo, width: 1.5),
                ),
              ),
              child: Text(
                'Regresar',
                style: TextStyle(
                  color: colorBotonPrimarioFondo,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 20),
          // Botón Subir
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                // Lógica para subir producto
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: colorBotonPrimarioFondo,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Subir',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Acción del modal para los selectores de categoría, género, etc.
  void _mostrarModalSelector(String titulo) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          height: 300, // Altura de ejemplo
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Selecciona $titulo',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Center(child: Text('Aquí va la lista de opciones...')),
            ],
          ),
        );
      },
    );
  }

  /// Acción del modal "Regresar" o "Guardar borrador"
  void _mostrarModalRegresar() {
    showDialog(
      context: context,
      // ⬇️ CAMBIO CLAVE: Le llamamos dialogContext para no confundir a Flutter
      builder: (BuildContext dialogContext) { 
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('¿Qué deseas hacer?'),
          content: const Text('Si regresas sin guardar, perderás los datos ingresados.'),
          actions: [
            // BOTÓN 1: Salir sin guardar
            TextButton(
              onPressed: () {
                // 1. Cerramos el modal usando SU propio contexto
                Navigator.pop(dialogContext); 
                
                // 2. Cerramos la pantalla de NuevoProducto usando el contexto original
                Navigator.pop(context); 
              },
              child: const Text('Regresar', style: TextStyle(color: Colors.grey)),
            ),
            
            // BOTÓN 2: Guardar borrador
            ElevatedButton(
              onPressed: () {
                // TODO: Tu lógica para guardar en Firebase
                
                // 1. Cerramos el modal
                Navigator.pop(dialogContext); 
                
                // 2. Cerramos la pantalla
                Navigator.pop(context); 
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFA6480B),
              ),
              child: const Text('Guardar borrador', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }
}

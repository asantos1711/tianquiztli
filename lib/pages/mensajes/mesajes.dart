import 'package:flutter/material.dart';

class PantallaMensajes extends StatefulWidget {
  const PantallaMensajes({super.key});

  @override
  State<PantallaMensajes> createState() => _PantallaMensajesState();
}

class _PantallaMensajesState extends State<PantallaMensajes> {
  // Estado para controlar qué pestaña está activa
  bool esVenta = true;

  // Colores extraídos de la imagen
  final Color colorPrincipal = const Color(0xFFAC400B); // Marrón/Naranja
  final Color colorPunto = const Color(0xFF0C6B73); // Azul verdoso
  final Color colorFondo = const Color(0xFFFDFDFD);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
       appBar: AppBar(
        leading: Image.asset('assets/icons/IconPerson.png', width: 16, height: 16),
        actions: [
          IconButton(onPressed: () {}, icon: Image.asset('assets/icons/IconNotificacion.png', width: 26, height: 26))
        ],
        title: TextField(
          decoration: InputDecoration(
            hintText: 'Busca Principal',
            border: InputBorder.none,
            prefixIcon: Icon(Icons.search),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 15),
            _construirSelector(),
            _construirFiltro(),
            Expanded(
              child: _construirLista(),
            ),
          ],
        ),
      ),
    );
  }

  /// Construye el botón de Switch (Venta / Compra)
  Widget _construirSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 50.0),
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: colorFondo,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: colorPrincipal, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 2,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () => setState(() => esVenta = true),
                child: Container(
                  decoration: BoxDecoration(
                    color: esVenta ? colorPrincipal : colorFondo,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(3),
                      bottomLeft: Radius.circular(3),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'Venta',
                    style: TextStyle(
                      color: esVenta ? Colors.white : colorPrincipal,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
            // Divisor central sutil
            Container(width: 1.5, color: colorPrincipal),
            Expanded(
              child: GestureDetector(
                onTap: () => setState(() => esVenta = false),
                child: Container(
                  decoration: BoxDecoration(
                    color: !esVenta ? colorPrincipal : colorFondo,
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(3),
                      bottomRight: Radius.circular(3),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'Compra',
                    style: TextStyle(
                      color: !esVenta ? Colors.white : colorPrincipal,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Construye el ícono de ajustes/filtro alineado a la derecha
  Widget _construirFiltro() {
    return Padding(
      padding: const EdgeInsets.only(right: 15.0, top: 10.0),
      child: Align(
        alignment: Alignment.centerRight,
        child: Icon(
          Icons.tune, // Ícono de filtro/ajustes
          color: Colors.brown[700],
          size: 28,
        ),
      ),
    );
  }

  /// Construye la lista dependiendo del estado seleccionado
  Widget _construirLista() {
    // Datos simulados para emular la imagen "image_df9279.png"
    final int cantidadItems = esVenta ? 2 : 3;
    final String nombreBase = esVenta ? 'Nombre comprador' : 'Nombre vendedor';

    return ListView.separated(
      itemCount: cantidadItems,
      separatorBuilder: (context, index) => Divider(
        color: Colors.orange.withOpacity(0.2),
        height: 1,
        indent: 20,
        endIndent: 20,
      ),
      itemBuilder: (context, index) {
        // Simulamos las fechas de la imagen
        String fecha = 'Hoy';
        if (index == 1) fecha = 'Ayer';
        if (index == 2) fecha = '15 Jun';

        // Simulamos que el primer item (o todos en compra) tienen punto de no leído
        bool noLeido = (esVenta && index == 0) || (!esVenta);

        return _construirItemLista(
          nombre: nombreBase,
          mensaje: 'Último mensaje',
          fecha: fecha,
          noLeido: noLeido,
        );
      },
    );
  }

  /// Construye cada fila individual de la lista
  Widget _construirItemLista({
    required String nombre,
    required String mensaje,
    required String fecha,
    required bool noLeido,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 15.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Indicador de mensaje no leído (punto)
          Padding(
            padding: const EdgeInsets.only(top: 15.0, right: 5.0),
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: noLeido ? colorPunto : Colors.transparent,
              ),
            ),
          ),
          // Avatar
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.grey[500],
            child: const Icon(
              Icons.person,
              color: Colors.white,
              size: 35,
            ),
          ),
          const SizedBox(width: 15),
          // Textos
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 2),
                Text(
                  nombre,
                  style: TextStyle(
                    color: colorPrincipal,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  mensaje,
                  style: TextStyle(
                    color: Colors.grey[800],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          // Fecha
          Padding(
            padding: const EdgeInsets.only(top: 5.0),
            child: Text(
              fecha,
              style: TextStyle(
                color: Colors.grey[800],
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
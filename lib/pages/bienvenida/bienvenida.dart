import 'package:flutter/material.dart';
import 'package:tianquiztli/pages/Navigacion.dart';

class Bienvenida extends StatelessWidget {
  const Bienvenida({super.key});

  @override
  Widget build(BuildContext context) {
    // Paleta de colores consistente con el resto de la app
    final Color colorPrimario = const Color(0xFFA6480B);
    final Color colorTexto = const Color(0xFF3E1F0F);
    final Color colorFondo = Colors.white;

    return Scaffold(
      backgroundColor: colorFondo,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Spacer empuja el contenido para centrarlo dinámicamente
              const Spacer(),
              
              // --- SECCIÓN VISUAL (Logo/Ícono) ---
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: colorPrimario.withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.storefront_outlined, // Ícono de tienda/mercado
                  size: 110,
                  color: colorPrimario,
                ),
              ),
              const SizedBox(height: 40),
              
              // --- SECCIÓN DE TEXTOS ---
              Text(
                '¡Bienvenido a Tianquiztli!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: colorTexto,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                'Conecta, compra y vende en tu comunidad de forma rápida y segura.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  height: 1.5,
                ),
              ),
              
              const Spacer(),
              
              SizedBox(
                width: double.infinity, // Hace que el botón ocupe todo el ancho
                child: ElevatedButton(
                   onPressed: () => irCatalooPrincipal(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorPrimario,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Iniciar Sesión',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              // Botón Secundario: Registro
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => irCatalooPrincipal(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: BorderSide(color: colorPrimario, width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'Crear una cuenta',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: colorPrimario,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20), // Espacio de seguridad inferior
            ],
          ),
        ),
      ),
    );
  }

  void irCatalooPrincipal(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) => Navegacion(),
      ),
    );
  }
}

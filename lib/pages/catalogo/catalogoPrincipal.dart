import 'package:flutter/material.dart';
import 'package:tianquiztli/componentes/BannerAnuncio.dart';
import 'package:tianquiztli/pages/catalogo/cardProducto.dart';

class CatalogoPrincipal extends StatefulWidget {
  const CatalogoPrincipal({super.key});

  @override
  State<CatalogoPrincipal> createState() => _CatalogoPrincipalState();
}

class _CatalogoPrincipalState extends State<CatalogoPrincipal> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BannerAnuncio(),
               Text('Categoria 1', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Column(
                  children: [
                    Row(
                  children: [
                    CardProducto(),
                    SizedBox(width: 10),
                    CardProducto(),
                    SizedBox(width: 10),
                    CardProducto(),
                    SizedBox(width: 10),
                    CardProducto(),
                  ],
                )],
                ),
              ),
              SizedBox(height: 10),
              
               Text('Categoria 2', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
               SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    CardProducto(),
                    SizedBox(width: 10),
                    CardProducto(),
                    SizedBox(width: 10),
                    CardProducto(),
                    SizedBox(width: 10),
                    CardProducto(),
                  ],
                ),
              ),
              SizedBox(height: 10),
               Text('Categoria 3', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
               SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    CardProducto(),
                    SizedBox(width: 10),
                    CardProducto(),
                    SizedBox(width: 10),
                    CardProducto(),
                    SizedBox(width: 10),
                    CardProducto(),
                  ],
                ),
              ),
            ]),
        
      ),
    ));
  }
}
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:tianquiztli/firebase/firebase_instances.dart';
import 'package:carousel_slider/carousel_slider.dart';

class BannerAnuncio extends StatefulWidget {
  const BannerAnuncio({super.key});

  @override
  State<BannerAnuncio> createState() => _BannerAnuncioState();
}

class _BannerAnuncioState extends State<BannerAnuncio> {
  bool isLoading = false;
  List<String> bannerUrls = [];
  StreamSubscription? _bannerSubscription;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    obtenerBanner();
  }

  void obtenerBanner() {
    setState(() {
      isLoading = true;
    });

    final ref = MyFirebase.refRT().child('app/banner');

    // Usamos onValue.listen en lugar de .get()
    _bannerSubscription = ref.onValue.listen(
      (event) {
        final data = event.snapshot.value;

        if (data != null) {
          List<String> urls = [];

          // Mismo casteo seguro que usamos antes
          if (data is List) {
            urls = data
                .where((e) => e != null)
                .map((e) => e.toString())
                .toList();
          } else if (data is Map) {
            urls = data.values.map((e) => e.toString()).toList();
          }

          // Cada vez que cambie algo en Firebase, este setState se vuelve a ejecutar
          setState(() {
            bannerUrls = urls;
            isLoading = false;
          });
        } else {
          // Si borran todos los banners
          setState(() {
            bannerUrls = [];
            isLoading = false;
          });
        }
      },
      onError: (error) {
        print('Error al escuchar banners: $error');
        setState(() {
          isLoading = false;
        });
      },
    );
  }

  // 3. MUY IMPORTANTE: Cancelar la suscripción al destruir el widget
  @override
  void dispose() {
    _bannerSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Center(child: CircularProgressIndicator());
    }

    if (bannerUrls.isEmpty) {
      return Container(
        margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        height: 100,
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: Colors.brown,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(child: Text('No hay anuncios disponibles')),
      );
    }

    return Container(
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      height: 100,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: CarouselSlider(
        options: CarouselOptions(
          height: 100,
          autoPlay: true,
          autoPlayInterval: Duration(seconds: 6),
          pauseAutoPlayOnManualNavigate: true,
          viewportFraction: 1.0,
        ),
        items: bannerUrls.map((i) {
          return Builder(
            builder: (BuildContext context) {
              return Container(
                width: MediaQuery.of(context).size.width,
                // margin: EdgeInsets.symmetric(horizontal: 5.0),
                decoration: BoxDecoration(color: Colors.white),
                child: Image.network(i, fit: BoxFit.cover),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}

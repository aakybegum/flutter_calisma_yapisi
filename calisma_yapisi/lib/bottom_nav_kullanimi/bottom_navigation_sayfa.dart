import 'package:calisma_yapisi/bottom_nav_kullanimi/sayfa_bir.dart';
import 'package:calisma_yapisi/bottom_nav_kullanimi/sayfa_iki.dart';
import 'package:calisma_yapisi/bottom_nav_kullanimi/sayfa_uc.dart';
import 'package:flutter/material.dart';

class BottomNavigationSayfa extends StatefulWidget {
  const BottomNavigationSayfa({super.key});

  @override
  State<BottomNavigationSayfa> createState() => _BottomNavigationSayfaState();
}

class _BottomNavigationSayfaState extends State<BottomNavigationSayfa> {

  int secilenIndex = 0;
  var sayfalar = [const SayfaBir(), const SayfaIki(), const SayfaUc()];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bottom Navigation"), backgroundColor: Colors.blueGrey,),
      body: sayfalar[secilenIndex],
      bottomNavigationBar: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.looks_one), label: "Bir"),
            BottomNavigationBarItem(icon: Icon(Icons.looks_two), label: "İki"),
            BottomNavigationBarItem(icon: Icon(Icons.looks_3), label: "Üç"),
          ],
      currentIndex: secilenIndex,
      backgroundColor: Colors.blueGrey,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white.withOpacity(0.3),
      onTap: (indeks){
            setState(() {
              secilenIndex = indeks;
            });
    },),
    );
  }
}

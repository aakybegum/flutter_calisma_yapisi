import 'package:calisma_yapisi/kisiler.dart';
import 'package:calisma_yapisi/oyun_ekrani.dart';
import 'package:flutter/material.dart';

class Anasayfa extends StatefulWidget {
  const Anasayfa({super.key});

  @override
  State<Anasayfa> createState() => _AnasayfaState();
}

class _AnasayfaState extends State<Anasayfa> {
  int sayac = 0;
  bool kontrol = false;

  @override
  void initState() {
    super.initState();
    print("initState() çalıştı");
  }

  //Arayüze veri aktarımını Future Builder ile gerçekleştiriyoruz.




  @override
  Widget build(BuildContext context) {
    print("build() çalıştı");

    return Scaffold(
      appBar: AppBar(title: const Text("Anasayfa"),),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text("Sonuç : $sayac"),
            ElevatedButton(onPressed: (){

              setState(() {
                sayac = sayac + 1;
              });
            }, child: const Text("Tıkla")),
            ElevatedButton(onPressed: (){
              var kisi = Kisiler(ad: "ahmet", yas: 25, boy: 1.78, bekar: true);
              Navigator.push(context, MaterialPageRoute(builder: (context) => OyunEkrani(kisi: kisi)))
              .then((value){
                print("anasayfaya dönüldü.");
              });
            }, child: const Text("Başla")),

            Visibility(visible: kontrol, child: const Text("Merhaba")), //kontrol = false ise görünmez olur. True ise görünür.
            Text(kontrol ? "Merhaba" : "Güle Güle", style: TextStyle(color: kontrol ? Colors.blue : Colors.red),),

            ((){
              if(kontrol){
                return const Text("Merhaba", style: TextStyle(color: Colors.blue),);
              }else{
                return const Text("Güle Güle", style: TextStyle(color: Colors.red),);
              }
            }()),

            ElevatedButton(onPressed: (){
              setState(() {
                kontrol = true;
              });
            }, child: const Text("Durum 1 (True) ")),
            ElevatedButton(onPressed: (){
              setState(() {
                kontrol = false;
              });
            }, child: const Text("Durum 2 (False) ")),
          ],
        ),
      )
    );
  }
}

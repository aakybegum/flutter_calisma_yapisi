import 'package:calisma_yapisi/kisiler.dart';
import 'package:calisma_yapisi/sonuc_ekrani.dart';
import 'package:flutter/material.dart';


class OyunEkrani extends StatefulWidget {

  final Kisiler kisi;


  OyunEkrani({required this.kisi});

  @override
  State<OyunEkrani> createState() => _OyunEkraniState();
}

//Üst sınıfın değişkenlerine alt sınıftan Widget keyword ü ile erişebiliyoruz.

class _OyunEkraniState extends State<OyunEkrani> {

  Future<bool> geriDonusTusu(BuildContext context) async {
    print("Navigation geri tuşu seçildi");
    return false; //false ise geri dönüş çalışmaz. true olursa önceki sayfaya geri dönüş olur.
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Oyun Ekranı"),
        leading: IconButton(onPressed: (){
          print("AppBar geri tuşu seçildi");
          Navigator.pop(context);
        }, icon: const Icon(Icons.arrow_back_ios_new)),
      ),
      body: PopScope(
        canPop: false,                               //false ise geri tuşuyla sayfadan cıkılmaz.
        onPopInvokedWithResult: (didPop, result) {  //didpop → gerçekten geri dönüş oldu mu, result → eğer pop ile veri gönderildiyse o veri. canPop: false oldugu için didPop zaten false olacak.
          print("Navigation geri tuşu seçildi");
        },

        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text("${widget.kisi.ad} - ${widget.kisi.yas} - ${widget.kisi.boy} - ${widget.kisi.bekar} "),
              ElevatedButton(onPressed: (){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const SonucEkrani() )); // olduğu sayfayı backstackten siliyor. dönüşte bir daha oyun ekranına dönmeyecek. anasayfaya dönecek
              }, child: const Text("Bitti"),),
            ],
          ),
        ),
      ),
    );
  }
}

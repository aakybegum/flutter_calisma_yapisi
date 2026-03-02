import 'package:flutter/material.dart';

class KullaniciEtkilesimSayfa extends StatefulWidget {
  const KullaniciEtkilesimSayfa({super.key});

  @override
  State<KullaniciEtkilesimSayfa> createState() => _KullaniciEtkilesimSayfaState();
}

class _KullaniciEtkilesimSayfaState extends State<KullaniciEtkilesimSayfa> {

  //verileri almak için çalışma
  var tfControl = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kullanıcı Etkileşim Sayfası"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(  mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          children: [
            ElevatedButton(onPressed: (){
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: const Text("Silmek istiyor musun?"),
                  action: SnackBarAction(label: "Evet", onPressed: (){
                    ScaffoldMessenger.of(context).showSnackBar(

                      SnackBar(content: const Text("Silindi"),),

                    );
                  },)
                  ,)
              );
            }, child: const Text("Snackbar "),),

            ElevatedButton(onPressed: (){
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: const Text("Silmek istiyor musun?", style: TextStyle(color: Colors.deepPurpleAccent),),
                    backgroundColor: Colors.white,
                    action: SnackBarAction(label: "Evet", textColor: Colors.green, onPressed: (){
                      ScaffoldMessenger.of(context).showSnackBar(

                        SnackBar(content: const Text("Silindi", style: TextStyle(color: Colors.red),),),

                      );
                    },)
                    ,)
              );

            }, child: const Text("Snackbar (Özel)"),),

            ElevatedButton(onPressed: (){
              showDialog(
                  context: context,
                  builder: (BuildContext context){
                    return AlertDialog(
                      title : const Text("Geçersiz "),
                      content: const Text("Lütfen daha sonra tekrar deneyin."),
                      actions: [
                        TextButton(onPressed: (){

                          Navigator.pop(context);
                        }, child: const Text("Tamam")),
                        TextButton(onPressed: (){

                          Navigator.pop(context);
                        }, child: const Text("İptal"))
                      ],

                    );
                  }

              );

            }, child: const Text("Alert"),),

            ElevatedButton(onPressed: (){
              showDialog(
                  context: context,
                  builder: (BuildContext context){
                    return AlertDialog(
                      title : const Text("Kayıt İşlemi "),
                      content: TextField(
                        controller: tfControl,
                        decoration: const InputDecoration(hintText: "Veri Giriniz."),
                      ),
                      backgroundColor: Colors.white,
                      actions: [
                        TextButton(onPressed: (){
                          print("İptal Seçildi.");
                          Navigator.pop(context);
                        }, child: const Text("İptal")),
                        TextButton(onPressed: (){
                          print("Alınan veri : ${tfControl.text}");
                          Navigator.pop(context);
                          tfControl.text = "";
                        }, child: const Text("Kaydet"))
                      ],

                    );
                  }

              );

            }, child: const Text("Alert (Özel)"),)
          ],

        ),

      ),

    );
  }
}

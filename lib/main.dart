import 'package:crypto_calc/Pages/impressum.dart';
import 'package:flutter/material.dart'; // Hier wird das Paket flutter mit den widgets importiert
import 'package:crypto_calc/Pages/manual_calc.dart';
import 'package:crypto_calc/Pages/home_page.dart';

void main() {
  //Einstieg in jede App
  runApp(
      const MyApp()); //Hier wird die App zum Laufen gebracht und welche App, hier "MyApp"
}

class MyApp extends StatelessWidget {
  //Hier wird die Klasse MyApp definiert und erbt von der Flutterklasse "StatelessWidget", da wir Flutter nutzen möchten
  const MyApp({super.key}); //Konstruktor

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    //Die build Methode dient zum Anzeige auf den Bildschirm
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(), //Hier wird die home_page.dart verwiesen und gestartet
      routes: {
        '/home_page': (context) => HomePage(),
        '/manual_calc': (context) => ManualCalc(),
        '/impressum': (context) => MyImpressum(),
      },
    ); //
  }
}

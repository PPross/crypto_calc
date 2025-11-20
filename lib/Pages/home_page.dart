import 'package:crypto_calc/components/button.dart';
import 'package:flutter/material.dart'; // Hier wird das Paket flutter mit den widgets importiert

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        //Scaffold ist wie eine leere Leinwand auf der man in Flutter dinge anzeigen kann, ohne geht nicht.
        backgroundColor: Color.fromARGB(255, 160, 201, 165),
        body: SafeArea(
          child: Column(children: [
            SizedBox(height: 100),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Crypto Calculations",
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 10),
                Image.asset(
                  "lib/images/krypto-brieftasche.png",
                  height: 40,
                )
              ],
            ),
            SizedBox(height: 100),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: MyButton(
                myImage: "lib/images/bitcoin.png",
                myText: "Manual Calc",
                event: () => Navigator.pushNamed(context, '/manual_calc'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              //Mit Padding werden zu dem Platz vom 1. Button +15 Pixel gerechnet und somit 30 Pixel Abstand
              child: MyButton(
                myImage: "lib/images/etherum.png",
                myText: "TBD Calc",
                event: () => Navigator.pushNamed(context, '/etherum_calc'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: MyButton(
                myImage: "lib/images/solana.png",
                myText: "TBD Calc",
                event: () => Navigator.pushNamed(context, '/solana_calc'),
              ),
            ),
          ]),
        ),
        floatingActionButton: FloatingActionButton.extended(
            onPressed: () => Navigator.pushNamed(context, '/impressum'),
            backgroundColor: Color.fromARGB(255, 255, 255, 255),
            label: const Text("Impressum")));
  }
}

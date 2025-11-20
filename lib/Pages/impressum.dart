import 'package:flutter/material.dart'; // Hier wird das Paket flutter mit den widgets importiert
import 'package:crypto_calc/components/customAppBar.dart';

class MyImpressum extends StatelessWidget {
  const MyImpressum({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 29, 129, 72),
      appBar: MyCustomAppBar(myHeaderText: "Impressum"),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 100),
            Container(
              alignment: Alignment.center,
              child: Text("Impressum"),
            )
          ],
        ),
      ),
    );
  }
}

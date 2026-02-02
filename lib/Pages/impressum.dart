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
            Text(
              "Welcome to my private used webApp",
            ),
            SizedBox(height: 10),
            Text(
              "This webApp is only used for private purposes.",
            ),
            Text(
              "If you have any questions, please reach out to Patrck Pross under the following Mail: pross.patrick@gmail.com.",
            )
          ],
        ),
      ),
    );
  }
}

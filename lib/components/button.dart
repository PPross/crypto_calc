import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final String myImage;
  final String myText;
  final void Function()? event;
  //Mit Final kann nach der Erstellung des Button widgets nichts mehr geändert werden
  const MyButton({
    super.key,
    required this.myImage,
    required this.myText,
    required this.event,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: event,
      child: Container(
        padding: EdgeInsets.all(20.0),
        decoration: BoxDecoration(
            color: Color.fromARGB(255, 224, 143, 20),
            borderRadius: BorderRadius.circular(30)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              myImage,
              width: 30,
            ),
            SizedBox(width: 10),
            Text(
              myText,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
              ),
            ),
            SizedBox(width: 10),
            Icon(
              Icons.arrow_forward,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}

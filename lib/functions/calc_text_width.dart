import 'package:flutter/material.dart';

double calcMaxTextWidth(
  BuildContext context,
  List myLabels, {
  TextStyle? mystyle,
}) {
  final textPainters = myLabels.map((label) {
    //.map Funktion aus Dart und führt den Code im Block {...} für jedes Element in myLabels aus, label ist eine Variable, die in map Funktion verwendet wird
    //TextPainter ein Flutter Objekt zeichnet Text vor (Größe, Breite und Höhe) ohne auf Bildschirm darzustellen
    final painter = TextPainter(
      //TextSpan Objekt benötigt und beschreibt welcher Text mit welchem Style
      text: TextSpan(
        text: label,
        style: mystyle ?? Theme.of(context).textTheme.bodyMedium,
        //?? wenn style 0, dann rechten Teil
      ),
      textDirection: TextDirection.ltr, //Schreibrichtung, wegen Breitenmessung
    )..layout();
    //.. ist der Dart Cascade-Operator und erlaubt mehrere Befehle hintereinander ausführen kann z.b. final p =person(); p.name = "Lisa", gleiche wie ..name = "Lisa"
    //.layout() ist der Schritt, der den Text tatsächlich berechnet, also Stil anwendet, Text rendert (unsichtbar) und dann breite & Höhe des Texts
    return painter.width;
  }).toList(); //.toList erstellt aus den Ergebnissen aus {...} wieder eine Liste und hier textPainters
  //print("Der Wert ist $textPainters");
  return textPainters.isEmpty
      ? 0
      : textPainters.reduce((a, b) => a > b ? a : b);
}

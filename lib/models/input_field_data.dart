import 'package:flutter/material.dart';

class InputFieldData {
  final String frontText;
  final String labelText;
  final bool isOutput;
  final TextEditingController mycontroller;

  InputFieldData({
    required this.frontText,
    required this.labelText,
    this.isOutput = false,
  }) : mycontroller = TextEditingController();
}

import 'package:flutter/material.dart';

class MyInputField extends StatelessWidget {
  final Function(String)? onChanged;
  final String myFrontText;
  final double frontTextWidth;
  final String myLabelText;
  final TextStyle myTextStyle;
  final bool isOutput;
  final String? outputText;
  final TextEditingController myFieldController;

  const MyInputField({
    super.key,
    required this.myFrontText,
    required this.frontTextWidth,
    required this.myLabelText,
    required this.myTextStyle,
    this.isOutput = false, //default: Eingabefeld
    this.outputText,
    required this.myFieldController,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    //final TextWidthMap = Map.fromIterables(myLabels, maxFrontTextWidth); --> Damit könnte ich zwei Listen in eine Map umändern
    //print(TextWidthMap);
    return Padding(
      padding: const EdgeInsets.fromLTRB(10.0, 50.0, 20.0, 0.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: frontTextWidth + 5,
            child: Text(myFrontText, style: myTextStyle),
          ),
          const SizedBox(width: 5.0),
          Expanded(
            child: isOutput
                ? Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(150, 215, 221, 226),
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.white,
                          width: 1,
                        ),
                      ),
                    ),
                    child: Text(
                      outputText ?? '',
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  )
                : TextField(
                    controller: myFieldController,
                    onChanged: onChanged,
                    decoration: InputDecoration(
                      labelText: myLabelText,
                      filled: true,
                      fillColor: Color.fromARGB(150, 215, 221, 226),
                      enabledBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                      focusedBorder: const UnderlineInputBorder(
                          borderSide:
                              BorderSide(color: Color.fromARGB(255, 0, 0, 0))),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

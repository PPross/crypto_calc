import 'package:flutter/material.dart';
import 'package:crypto_calc/components/inputField.dart';
import 'package:crypto_calc/functions/calc_text_width.dart';
import 'package:crypto_calc/components/customAppBar.dart';
import 'package:crypto_calc/models/input_field_data.dart';

class ManualCalc extends StatefulWidget {
  const ManualCalc({super.key});

  static const myLabelTextStyle =
      TextStyle(color: Color.fromARGB(255, 255, 255, 255), fontSize: 20);

  @override
  State<ManualCalc> createState() => _ManualCalcState();
}

class _ManualCalcState extends State<ManualCalc> {
  /* late since it is calculated later and before first @override to make it available in each method*/
  late double maxFrontTextWidth;
  late final List<InputFieldData> inputFields;
  final myAmountController = TextEditingController();
  double profit = 0.0;
  double profitPercent = 0.0;

  void calculateProfit() {
    final double myKaufmenge =
        double.tryParse(inputFields[0].mycontroller.text) ?? 0;
    final double myKaufpreis =
        double.tryParse(inputFields[1].mycontroller.text) ?? 0;
    final double myVerkaufspreis =
        double.tryParse(inputFields[2].mycontroller.text) ?? 0;

    final result = (myVerkaufspreis - myKaufpreis) * myKaufmenge;

    double resultPercent = 0.0;
    if (myKaufpreis > 0) {
      resultPercent = ((myVerkaufspreis - myKaufpreis) / myKaufpreis) * 100.0;
    }

    setState(() {
      profit = result;
      this.profitPercent = resultPercent;
    });
  }

  @override
  void initState() {
    super.initState();

    inputFields = [
      InputFieldData(
        frontText: "Kaufmenge",
        labelText: "Kaufmenge in Stueck",
      ),
      InputFieldData(
        frontText: "Kaufpreis",
        labelText: "Kaufpreis in €",
      ),
      InputFieldData(
        frontText: "Verkaufspreis",
        labelText: "Verkaufspreis in €",
      ),
      InputFieldData(
        frontText: "Gewinn:",
        labelText: "Gewinn in €",
        isOutput: true,
      ),
    ];
  }

  @override
  void dispose() {
    for (final x in inputFields) {
      x.mycontroller.dispose();
    }
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    maxFrontTextWidth = calcMaxTextWidth(
      context,
      inputFields.map((f) => f.frontText).toList(),
      mystyle: ManualCalc.myLabelTextStyle,
    ).ceilToDouble();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 29, 129, 72),
      appBar: const MyCustomAppBar(myHeaderText: "Manual Calculation"),
      body: Column(
        //That everything starts at the beginning, see Text widget in the column widget,
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          ...inputFields.map(
            (index) {
              return MyInputField(
                myFrontText: index.frontText,
                frontTextWidth: maxFrontTextWidth,
                myLabelText: index.labelText,
                myTextStyle: ManualCalc.myLabelTextStyle,
                isOutput: index.isOutput,
                outputText: index.isOutput
                    ? "${profit.toStringAsFixed(2)} €   (${profitPercent.toStringAsFixed(2)}) %"
                    : null,
                myFieldController: index.mycontroller,
                onChanged: index.isOutput ? null : (_) => calculateProfit(),
              );
            },
          ),
        ],
      ),
    );
  }
}

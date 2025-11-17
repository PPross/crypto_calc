import 'package:flutter/material.dart';

class MyCustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String myHeaderText;

  const MyCustomAppBar({
    super.key,
    required this.myHeaderText,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        myHeaderText,
        style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 255),
            fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
      backgroundColor: Colors.transparent,
      elevation: 20,
      leading: Icon(Icons.menu),
      //*****Schauen ob nach actions auch ein Row geht */
      actions: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 8.0, right: 8.0),
          child: IconButton.filledTonal(
            highlightColor: Color.fromARGB(255, 153, 5, 5),
            //wenn man lange draufbleibt, dann wird es zu weis,
            icon: const Icon(Icons.home),
            style: IconButton.styleFrom(
              //hier wird Hintergrund weis,
              backgroundColor: Color.fromARGB(255, 255, 255, 255),
              foregroundColor: Colors.black, //Hier wird Icon schwarz,
            ),
            tooltip: 'Back to Home',
            onPressed: () => Navigator.pushNamed(context, '/home_page'),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 0.0, right: 8.0),
          child: IconButton.filledTonal(
            color: Colors.black,
            icon: const Icon(Icons.settings),
            tooltip: "To Settings",
            onPressed: () => {print("Hello I'm a setting button")},
          ),
        )
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

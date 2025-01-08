import 'package:college/pages/viewall.dart';
import 'package:flutter/material.dart';


class Menu1 extends StatefulWidget {
  const Menu1({super.key});

  @override
  State<Menu1> createState() => _MenuSystemState();
}

class _MenuSystemState extends State<Menu1> {
  final List<Widget> pages = [ViewAll()];
  int currentIndexValue = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("VISITOR"),
        leading: GestureDetector(
          onTap: () {
            print("Clicked");
          },
          child: Icon(Icons.account_box),
        ),
      ),
      body: pages[currentIndexValue],
    );
  }
}
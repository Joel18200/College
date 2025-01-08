import 'package:flutter/material.dart';
import 'package:college/pages/visitoradd.dart';
import 'package:college/pages/viewall.dart';

class Menu extends StatefulWidget {
  const Menu({super.key});

  @override
  State<Menu> createState() => _MenuSystemState();
}

class _MenuSystemState extends State<Menu> {
  final List<Widget> pages = [Addv(), ViewAll()];
  int currentIndexValue = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("VISITOR"),
        leading: GestureDetector(
          onTap: () {
            print("Logo Clicked");
          },
          child: Icon(Icons.account_box),
        ),
      ),
      body: pages[currentIndexValue],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndexValue,
        onTap: (index) {
          setState(() {
            currentIndexValue = index;
          });
        },
        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.account_box), label: "ADD VISITOR"),
          BottomNavigationBarItem(
              icon: Icon(Icons.view_comfortable_rounded),
              label: "VIEW ALL VISITORS")
        ],
      ),
    );
  }
}
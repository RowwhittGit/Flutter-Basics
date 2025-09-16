import 'package:flutter/material.dart';

class Democlass2 extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return DemoClass2State();
  }
}

class DemoClass2State extends State<Democlass2> {
  Widget demoFunction(Size size, String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          height: size.height / 5,
          width: size.width / 5,
          decoration: BoxDecoration(
            color: Colors.blue,
            border: Border.all(color: Colors.amber),
            borderRadius: BorderRadius.circular(50),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.people, color: Colors.white, size: 50),
              Text(
                title, // ✅ now using the function parameter
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          demoFunction(size, "Demo pcps"),
          demoFunction(size, "Demo pcps2"),
          demoFunction(size, "Demo pcps3"),
        ],
      ),
    );
  }
}

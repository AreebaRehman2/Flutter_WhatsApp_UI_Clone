import 'package:flutter/material.dart';

class CommunitiesView extends StatelessWidget {
  const CommunitiesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff121212),
      body: Center(
        child: Text(
          "communities",
          style: TextStyle(fontSize: 30, color: Colors.white),
        ),
      ),
    );
  }
}

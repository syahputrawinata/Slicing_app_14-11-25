import 'package:flutter/material.dart';

class DonatePage extends StatelessWidget {
  const DonatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Donate Page"),
      ),
      body: Center(
        child: Text("This is the Donate Page"),
      ),
    ) ;
  }
}
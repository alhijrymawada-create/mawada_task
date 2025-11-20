import 'package:flutter/material.dart';

class Towpage extends StatelessWidget {
  final String name;
  Towpage({super.key,
    required this.name
  });

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text('Tow Page' , style: TextStyle(color: Colors.white),),backgroundColor: Colors.indigoAccent,),
      backgroundColor: Color(0xffeedfcb),
      body: Center(
        child: Text(name),
      ),
    );
  }
}
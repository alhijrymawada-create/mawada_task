import 'package:flutter/material.dart';
import 'TowPage.dart';

class Homepage extends StatefulWidget {
  Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  TextEditingController _controller1= TextEditingController();
  TextEditingController _controller2= TextEditingController();
  late String controller3;
  void _login(){
    setState(() {
      _controller2.text=_controller1.text;
    });
  }
  void _Navgitor(){
    Navigator.push(
        context,
        MaterialPageRoute(builder: (context)=>Towpage(
            name: _controller1.text
        )));
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Scaffold(
        appBar: AppBar(title: Text('Home Page' ,style: TextStyle(color: Colors.white),),backgroundColor: Colors.indigoAccent,),
        backgroundColor: Color(0xffeedfcb),
        body: Column(
          children: [
            SizedBox(height: 20,),
            TextField(
              decoration: InputDecoration(
                  labelText: 'Enter the Name',
                  hintText:'Mawada' ,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0)
                  )
              ),
              controller: _controller1,
            ),
            SizedBox(height: 20,),
            TextField(
              decoration: InputDecoration(
                  labelText: ' the Name',
                  //  hintText:'Mawada' ,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0)
                  )
              ),
              controller: _controller2,
              readOnly: true,
            ),
            ElevatedButton(
                onPressed: (){
                  _login();
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigoAccent),
                child: Text('Submit' , style: TextStyle(color: Colors.white),)),
            ElevatedButton(
                onPressed: (){
                  _Navgitor();
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigoAccent),
                child: Text('Navgitor' , style: TextStyle(color: Colors.white),)),
          ],
        ),
      ),
    );
  }
}

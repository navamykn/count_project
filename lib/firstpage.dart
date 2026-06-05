import 'package:flutter/material.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  int count =0;
  void increment(){
    setState(() {
      count++;
    });
  }
  void decrement(){
    setState(() {
      count--;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Counter App",
        ),
        centerTitle: true,
        backgroundColor: Colors.yellow,
      ),
      body: 
      Padding(
        padding: const EdgeInsets.all(15.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
           children: [
            Text(
              "Count:$count",style: TextStyle(fontSize: 27,fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                  increment();
                },
                 child: Text("+")),
                 SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                  decrement();
                },
                 child: Text("-")),
              ],
            )    
           ],
        ),
      ),
    ));
  }
}
import 'package:flutter/material.dart';
import 'package:ludo/import.dart';
import 'package:pinput/pinput.dart';

class Joinroom extends StatelessWidget {
   Joinroom({super.key});

  @override
  Widget build(BuildContext context) {
    final  pin = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text("Join Room", style: TextStyle(fontWeight: .bold)),
      ),
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Text("Enter The Room Code"),

          Row(
            children: [
              Container(height: 70,child: Text("Code 13224")),
              Icon(Icons.copy_all_rounded),
            ],
          ),

          Appbtn(txt: "Join Room"),

          Container(
            width: 300,
            padding: EdgeInsets.all(10),
            color: Colors.blue.withAlpha(100),
            child: Row(
              children: [
                Icon(Icons.info,size: 40,),
                SizedBox(width: 10,),
                Column(
                  children: [
                    Text("Ask your friend for"),
                    Text("the room code"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:ludo/import.dart';

class Createroom extends StatelessWidget {
  const Createroom({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Room",style: TextStyle(fontWeight: .bold),),),
      body: Column(
        children: [
          Text("Room Code"),
          Row(
            children: [
              Container(child: Text("Code 13224"),),
              Icon(Icons.copy_all_rounded)
            ],

          ),
          Container(child: Text("you"),), // use the listile in both
          Container(child: Text("Code 13224"),),
          Appbtn(txt: "Share Invite Link"),
          Row(
            children: [
              Divider(),
              Text("or"),
              Divider()
            ],
          ),
          Appbtn(txt: "Start game")

        ],
      ),
    );
  }
}


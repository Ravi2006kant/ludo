import 'package:flutter/material.dart';
import 'package:ludo/components/appbtn.dart';
import 'package:ludo/pages/createroom.dart';
import 'package:ludo/pages/joinroom.dart';
import 'package:ludo/pages/settings.dart';
import 'package:ludo/sharedPreference/preference.dart';

import '../import.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}
void get(){
   SharedPreference().save();
}
class _HomeState extends State<Home> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blueGrey,
                child: Icon(Icons.person, color: Colors.blue),
              ),
              title: Text("Hello"),
              subtitle: Text("User"),
              trailing: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Settings()),
                  );
                },
                icon: Icon(Icons.settings),
              ),
            ),
            Image.asset("assets/app_logo/logo.png", height: 300, width: 300),

            Appbtn(
              ico: Icons.add,
              txt: "Create Room",
              onpre: () async{
                //
                // final roomCode = await Supabase.instance.client
                //     .rpc('create_game_room');
                //
                // print('Room Code: $roomCode');

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Createroom()),
                );
              },
            ),
            Appbtn(
              ico: Icons.login_rounded,
              txt: "Join Room",
              onpre: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Joinroom()),
                );
              },
            ),
            // Center(
            //   child: Text("Hello", style: TextStyle(color: Colors.red)),
            // ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: .center,
              children: [
                Icon(Icons.shield, color: Colors.blue.withAlpha(100)),
                Text("  Private game"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

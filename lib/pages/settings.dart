import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ludo/import.dart';

class Settings extends StatelessWidget {
   Settings({super.key});
 final String? email = Supabase.instance.client.auth.currentUser!.email;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile", style: TextStyle(fontWeight: .bold)),
      ),
      body: Column(
        children: [
          CircleAvatar(radius: 50),
          Text("Player"),
          Text(email ?? "null"),
          Container(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.person_outline_rounded),
                  title: Text("Account Details"),
                  trailing: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.arrow_forward_ios_rounded),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.volume_down_rounded),
                  title: Text("Sound"),
                  trailing: CupertinoSwitch(
                    value: false,
                    onChanged: (context) {},
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.logout_rounded),
                  title: Text("Logout"),
                  trailing: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.arrow_forward_ios_rounded),
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            child: Row(
              children: [
                Icon(Icons.login_outlined, color: Colors.red),
                Text("Sign Out", style: TextStyle(color: Colors.red)),
              ],
            ),
          ),
          AnimatedContainer(
            duration: Duration(seconds: 2),
            child: Icon(Icons.receipt),
          ),
        ],
      ),
    );
  }
}

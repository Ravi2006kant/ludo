import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Appbtn extends StatelessWidget {
  const Appbtn({super.key, this.ico, required this.txt,this.onpre});
  final IconData? ico;
  final String txt;
 final void Function()? onpre;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
      child: SizedBox(
        height: 70,

        child: ElevatedButton(
          style: ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(Colors.blue),
            elevation: WidgetStatePropertyAll(0),
          ),
          onPressed: onpre,
          child: Row(
            mainAxisAlignment: .center,
            children: [
              Icon(ico, color: Colors.white, size: 30),
              SizedBox(width: 5),
              Text(
                txt,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: .bold,
                  color: Colors.white,
                ),
              ),
              Divider(height: 2, color: Colors.grey),

            ],
          ),
        ),
      ),
    );
  }
}

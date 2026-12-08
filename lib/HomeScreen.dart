import 'package:flutter/material.dart';
import 'package:revision_b/Library/UI/LoginScreen.dart';
import 'package:revision_b/News/UI/NewsBottomScreen.dart';
import 'package:revision_b/Random_Users/Ui/RandomUserScreen.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Revision B')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Randomuserscreen()),
                );
              },
              child: Text('Random Users'),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Newsbottom()),
                );
              },
              child: Text('News'),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Loginscreen()),
                );
              },
              child: Text('Library'),
            ),
          ],
        ),
      ),
    );
  }
}

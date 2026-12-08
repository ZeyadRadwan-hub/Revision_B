import 'package:flutter/material.dart';

class Randomuserinfoscreen extends StatelessWidget {
  Randomuserinfoscreen({super.key, this.user});
  dynamic user;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('User Info')),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 75,
                      backgroundImage: NetworkImage(user['picture']['large']),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Name: ${user['name']['first'] + ' ' + user['name']['last']}',
                    ),
                    Text('Email: ${user['email']}'),
                    Text(
                      'Location: ${user['location']['country'] + ' - ' + user['location']['city']}',
                    ),
                    Text('Phone: ${user['phone']}'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

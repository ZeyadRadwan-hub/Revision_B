import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:revision_b/Random_Users/Providers/RandomUsersProvider.dart';
import 'package:revision_b/Random_Users/Ui/RandomUserInfoScreen.dart';

class Randomuserscreen extends StatelessWidget {
  const Randomuserscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Random Users')),
      body: Consumer<Randomusersprovider>(
        builder: (context, value, child) {
          if (value.randomUsersModel == null) {
            value.fetchUsers();
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: value.randomUsersModel!.results.length,
            itemBuilder: (context, index) {
              final user = value.randomUsersModel!.results[index];
              return Card(
                elevation: 4,
                child: ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Randomuserinfoscreen(user: user),
                      ),
                    );
                  },
                  shape: Border.all(),
                  leading: Image.network(user['picture']['large']),
                  title: Text(
                    user['name']['first'] + ' ' + user['name']['last'],
                  ),
                  subtitle: Text(user['email']),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

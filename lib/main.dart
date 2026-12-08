import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:revision_b/HomeScreen.dart';
import 'package:revision_b/Library/Providers/AuthProvider.dart';
import 'package:revision_b/Library/Providers/BookProvider.dart';
import 'package:revision_b/Library/UI/BookSearchScreen.dart';
import 'package:revision_b/Library/UI/LoginScreen.dart';
import 'package:revision_b/News/Provider/NewsProvider.dart';
import 'package:revision_b/Random_Users/Providers/RandomUsersProvider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Randomusersprovider()),
        ChangeNotifierProvider(create: (context) => Newsprovider()),
        ChangeNotifierProvider(create: (context) => Authprovider()),
        ChangeNotifierProvider(create: (context) => Bookprovider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Booksearchscreen(),
      ),
    );
  }
}

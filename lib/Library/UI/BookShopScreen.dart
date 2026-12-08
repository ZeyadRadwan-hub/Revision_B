import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:revision_b/Library/Custom/CardView.dart';
import 'package:revision_b/Library/Providers/BookProvider.dart';
import 'package:revision_b/Library/UI/BookSearchScreen.dart';

class Bookshopscreen extends StatelessWidget {
  const Bookshopscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Book Shop'),
        actions: [
          Padding(
            padding: EdgeInsets.all(15),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Booksearchscreen()),
                );
              },
              icon: Icon(Icons.search_sharp),
            ),
          ),
        ],
      ),
      body: Consumer<Bookprovider>(
        builder: (context, value, child) {
          if (value.bookmodel == null) {
            value.fetchBooks();
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: value.bookmodel!.length,
            itemBuilder: (context, index) {
              final book = value.bookmodel![index];
              return CardView(book: book);
            },
          );
        },
      ),
    );
  }
}

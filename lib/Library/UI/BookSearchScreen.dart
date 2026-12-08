import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:revision_b/Library/Custom/CardView.dart';
import 'package:revision_b/Library/Providers/BookProvider.dart';

class Booksearchscreen extends StatelessWidget {
  const Booksearchscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final providerobject = Provider.of<Bookprovider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Search On Ur Book')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              onSubmitted: (value) async {
                if (value.isEmpty) {
                  return;
                }
                await providerobject.GetBookByName(Bookname: value.trim());
              },
            ),
          ),
          Expanded(
            child: Consumer<Bookprovider>(
              builder: (context, value, child) {
                if (value.searchmodel == null) {
                  return Center(child: Text('Search for a book.'));
                }
                return CardView(book: value.searchmodel);
              },
            ),
          ),
        ],
      ),
    );
  }
}

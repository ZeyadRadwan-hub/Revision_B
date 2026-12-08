import 'package:flutter/material.dart';

class CardView extends StatelessWidget {
  CardView({super.key, required this.book});
  dynamic book;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.all(10),
              child: Image.network(
                book.imageUrl ?? 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLY6Nhvk3YYZJtn7Fg98QgYTXd5ZHPhBHGLF-jH9KzxQ&s=10',
                fit: BoxFit.contain,
                width: double.infinity,
                height: 100,
              ),
            ),
            const SizedBox(height: 5),
            Text('Author: ${book.author ?? 'No author found.'}'),
            Text('Title: ${book.title ?? 'No title found.'}', maxLines: 2),
            Text(
              'Description: ${book.description ?? 'No description found.'}',
              maxLines: 2,
            ),
            Text('Price: ${book.price ?? 'No price found.'}'),
            Text('Rate: ${book.rate ?? 'No rate found.'}'),
          ],
        ),
      ),
    );
    ;
  }
}

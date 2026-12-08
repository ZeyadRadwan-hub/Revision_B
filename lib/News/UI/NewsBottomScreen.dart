import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:revision_b/News/Provider/NewsProvider.dart';
import 'package:revision_b/News/UI/NewsPageScreen.dart';

class Newsbottom extends StatelessWidget {
  const Newsbottom({super.key});
  final List<String> categories = const [
    'business',
    'entertainment',
    'general',
    'health',
    'science',
    'sports',
    'technology',
  ];

  @override
  Widget build(BuildContext context) {
    final providerObject = Provider.of<Newsprovider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Category Of News')),
      body: ListView.builder(
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: ElevatedButton(
                  onPressed: () async {
                    await providerObject.fetchNews(category: category);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            Newspagescreen(category: category),
                      ),
                    );
                  },
                  child: Text(category),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:revision_b/News/Provider/NewsProvider.dart';

class Newspagescreen extends StatelessWidget {
  Newspagescreen({super.key, this.category});
  var category;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('$category')),
      body: Consumer<Newsprovider>(
        builder: (context, value, child) {
          if (value.newsModel == null) {
            value.fetchNews(category: category);
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: value.newsModel!.totalResults,
            itemBuilder: (context, index) {
              final article = value.newsModel!.articles[index];
              return Card(
                elevation: 4,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.network(
                            article['urlToImage'] ?? 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLY6Nhvk3YYZJtn7Fg98QgYTXd5ZHPhBHGLF-jH9KzxQ&s=10',
                          ),
                          Text(
                            'Author: ${article['author'] ?? 'No author found'}',
                          ),
                          Text(
                            'Title: ${article['title'] ?? 'No title found'}',
                            maxLines: 2,
                          ),
                          Text(
                            'Description: ${article['description'] ?? 'No description found'}',
                            maxLines: 2,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  final List<Map<String, String>> items = const [
    {"name": "Item 1", "img": "https://picsum.photos/200"},
    {"name": "Item 2", "img": "https://picsum.photos/201"},
    {"name": "Item 3", "img": "https://picsum.photos/202"},
    {"name": "Item 4", "img": "https://picsum.photos/203"},
    {"name": "Item 5", "img": "https://picsum.photos/204"},
    {"name": "Item 6", "img": "https://picsum.photos/205"},
    {"name": "Item 7", "img": "https://picsum.photos/206"},
    {"name": "Item 8", "img": "https://picsum.photos/207"},
    {"name": "Item 9", "img": "https://picsum.photos/208"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Grid View Screen")),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemBuilder: (context, index) {
            return Card(
              child: Column(
                children: [
                  Expanded(
                    child: Image.network(
                      items[index]["img"]!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(4),
                    child: Text(items[index]["name"]!),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
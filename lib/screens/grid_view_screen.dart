import 'package:flutter/material.dart';

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  final List<Map<String, String>> items = const [
    {"name": "Flower", "img": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7j6OaLFw-qRMOEf4KTcKrscGgNBPr8zqubQ&s"},
    {"name": "Decor", "img": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0XOjw8_DcEItHGAoPCxWOtC6cp8dmbD55Tg&s"},
    {"name": "Food", "img": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQf4Ns8tAS2dz8SbOYfh_XsKVYpCJzuCIIijQ&s"},
    {"name": "Fruits", "img": "https://media.istockphoto.com/id/467652436/photo/fresh-mixed-fruits.jpg?s=612x612&w=0&k=20&c=sikWvsKC3oigZoxA44zaVCq2xSQb419bCP9J0q1eKBs=3"},
    {"name": "Bakery", "img": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS5W_YAmmLzhGlw24vNBWAmDIo1_cTu2WPnRQ&s"},
    {"name": "Trek", "img": "https://picsum.photos/205"},
    {"name": "River", "img": "https://picsum.photos/206"},
    {"name": "Study", "img": "https://picsum.photos/207"},
    {"name": "Wall", "img": "https://picsum.photos/208"},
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
import 'package:flutter/material.dart';

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  final List<Map<String, String>> items = const [
    {"name": "Flower", "img": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7j6OaLFw-qRMOEf4KTcKrscGgNBPr8zqubQ&s"},
    {"name": "Decor", "img": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0XOjw8_DcEItHGAoPCxWOtC6cp8dmbD55Tg&s"},
    {"name": "Food", "img": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQf4Ns8tAS2dz8SbOYfh_XsKVYpCJzuCIIijQ&s"},
    {"name": "Fruits", "img": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRYNPbE8XY4symdwxRKgf2WPKJU0tCRllcIpQ&s"},
    {"name": "Bakery", "img": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS5W_YAmmLzhGlw24vNBWAmDIo1_cTu2WPnRQ&s"},
    {"name": "Trek", "img": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcThOsXmspeQNXxnYrRCgJjrrRwqzBjRqBVx2g&s"},
    {"name": "River", "img": "https://images.unsplash.com/photo-1437482078695-73f5ca6c96e2?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cml2ZXJ8ZW58MHx8MHx8fDA%3D"},
    {"name": "Study", "img": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRaFifG6zbuyrBCHBbwpN7PAxtAAdmV_34aXg&s"},
    {"name": "Krishna", "img": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSi_Wvg4eNg1wKNqrttPYKCXFIkgnGM8403Fw&s"},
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
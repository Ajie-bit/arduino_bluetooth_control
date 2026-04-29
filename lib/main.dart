import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> menu = const [
    {
      "title": "LED/Lamp",
      "icon": "https://img.icons8.com/color/240/light-on.png",
    },
    {
      "title": "RGB Picker",
      "icon": "https://img.icons8.com/color/240/color-palette.png",
    },
    {
      "title": "Car Controller",
      "icon": "https://img.icons8.com/color/240/car.png",
    },
    {
      "title": "Switches",
      "icon": "https://img.icons8.com/color/240/toggle-on.png",
    },
    {
      "title": "Gamepad",
      "icon": "https://img.icons8.com/color/240/controller.png",
    },
    {
      "title": "Terminal",
      "icon": "https://img.icons8.com/color/240/console.png",
    },
    {
      "title": "Voice Terminal",
      "icon": "https://img.icons8.com/color/240/microphone.png",
    },
    {
      "title": "4x4 Keypad",
      "icon": "https://img.icons8.com/color/240/keypad.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFBDD0D3),

      appBar: AppBar(
        backgroundColor: const Color(0xFF2FA39A),
        elevation: 0,
        title: const Text(
          "Arduino Bluetooth Control",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        actions: const [
          Icon(Icons.power_settings_new),
          SizedBox(width: 10),
          Icon(Icons.more_vert),
          SizedBox(width: 10),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(14),
        child: GridView.builder(
          itemCount: menu.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.05,
          ),
          itemBuilder: (context, index) {
            return buildCard(menu[index]["title"]!, menu[index]["icon"]!);
          },
        ),
      ),
    );
  }

  Widget buildCard(String title, String iconUrl) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEAF1F2),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: () {},
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(iconUrl, height: 85),
            const SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}

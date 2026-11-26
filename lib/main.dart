import 'package:flutter/material.dart';
import 'mock.dart';

void main() {
  runApp(const ZX());
}

class ZX extends StatelessWidget {
  const ZX({super.key});

  void doSomething() {
    debugPrint("bla");
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: doSomething,
            icon: const Icon(Icons.menu),
          ),
          backgroundColor: Colors.blue,
          title: const Text("Profile"),
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                const SizedBox(height: 20),

                // Circular profile picture
                ClipOval(
                  child: Image.asset(
                    'assets/images/profile.png',
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 10),

                // Profile name
                const Text(
                  "Hega",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),
                ),

                const SizedBox(height: 10),

                // Student badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(88.888),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.school,
                        size: 17,
                        color: Colors.yellow,
                      ),
                      SizedBox(width: 4),
                      Text(
                        "Student",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // Four reusable cards in two columns
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final cardWidth =
                          (constraints.maxWidth - 12) / 2;

                      return Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          SizedBox(
                            width: cardWidth,
                            child: const Block(
                              'assets/images/card.png',
                              '80%',
                              colours: Colors.yellowAccent,
                            ),
                          ),
                          SizedBox(
                            width: cardWidth,
                            child: const Block(
                              'assets/images/card.png',
                              '90%',
                              colours: Colors.yellowAccent,
                            ),
                          ),
                          SizedBox(
                            width: cardWidth,
                            child: const Block(
                              'assets/images/card.png',
                              '75%',
                              colours: Colors.purpleAccent,
                            ),
                          ),
                          SizedBox(
                            width: cardWidth,
                            child: const Block(
                              'assets/images/card.png',
                              '85%',
                              colours: Colors.yellowAccent,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
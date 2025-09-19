import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("kar fritz pagas"),
          backgroundColor: Colors.deepPurple,
          actions: [
            IconButton(
              icon: Icon(Icons.star),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Star icon')),
                );
              },
            ),
            IconButton(
              icon: Icon(Icons.info),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Info icon')),
                );
              },
            ),
          ],
        ),
        body: ExamplePage(),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 0, // Always stays at index 0, no state change
          selectedItemColor: Colors.deepPurple,
          unselectedItemColor: Colors.grey,
          onTap: (int index) {
            // No setState or state change here
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.image),
              label: 'Image',
            ),
          ],
        ),
      ),
    );
  }
}

class ExamplePage extends StatelessWidget {
  const ExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[200],
      padding: EdgeInsets.all(24),
      margin: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Network image at the top
          Container(
            margin: EdgeInsets.only(bottom: 16),
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.network(
              'https://flutter.dev/images/flutter-logo-sharing.png',
              fit: BoxFit.cover,
            ),
          ),
          // ---------- ROW ----------
          Row(
            children: [
              Expanded(
                child: Container(
                  color: const Color.fromARGB(255, 12, 223, 205),
                  margin: EdgeInsets.only(right: 8),
                  height: 50,
                  child: Center(
                    child: Text(
                      "R1 Expanded",
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  color: const Color.fromARGB(255, 16, 29, 17),
                  padding: EdgeInsets.all(8),
                  height: 50,
                  child: Center(
                    child: Text(
                      "R2 Expanded",
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          // ---------- COLUMN ----------
          Expanded(
            child: Column(
              children: [
                // Row inside Column
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        color: const Color.fromARGB(255, 5, 108, 192),
                        margin: EdgeInsets.only(right: 8),
                        height: 40,
                        child: Center(
                          child: Text(
                            "Row-in-Col 1",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        color: Colors.indigo,
                        padding: EdgeInsets.all(8),
                        height: 40,
                        child: Center(
                          child: Text(
                            "Row-in-Col 2",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                // Expanded widget in Column
                Expanded(
                  child: Container(
                    color: const Color.fromARGB(255, 20, 32, 43),
                    margin: EdgeInsets.symmetric(vertical: 8),
                    child: Center(
                      child: Text(
                        "Expanded in Column",
                        style: TextStyle(fontSize: 16, color: const Color.fromARGB(255, 175, 173, 173)),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  color: const Color.fromARGB(255, 109, 3, 9),
                  padding: EdgeInsets.all(12),
                  child: Text(
                    "Styled Text with Padding/Margin",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  color: const Color.fromARGB(255, 136, 216, 6),
                  margin: EdgeInsets.all(8),
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  child: Text(
                    "Second Container with Margin & Padding",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
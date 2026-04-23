import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Digital ID Card',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const DigitalIDCard(),
    );
  }
}

class DigitalIDCard extends StatelessWidget {
  const DigitalIDCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Digital ID Card',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade800,
        elevation: 4,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade50,
              Colors.blue.shade100,
            ],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Card(
              elevation: 8,
              shadowColor: Colors.blue.shade200,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: Colors.blue.shade300,
                  width: 2,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white,
                      Colors.blue.shade50,
                    ],
                  ),
                ),
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // CircleAvatar with Profile Icon
                    CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.blue.shade200,
                      child: CircleAvatar(
                        radius: 55,
                        backgroundColor: Colors.blue.shade100,
                        child: Icon(
                          Icons.person,
                          size: 60,
                          color: Colors.blue.shade700,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Name Text
                    Text(
                      'Umma Sumaya',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade900,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 8),

                    // Batch & Department Text
                    Text(
                      'Batch: 63rd, Department of CSE',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 20),

                    // Divider
                    Divider(
                      thickness: 1,
                      color: Colors.blue.shade300,
                      indent: 10,
                      endIndent: 10,
                    ),

                    const SizedBox(height: 10),

                    // ID ListTile
                    ListTile(
                      leading: Icon(
                        Icons.badge,
                        color: Colors.blue.shade700,
                        size: 28,
                      ),
                      title: Text(
                        'ID: 0182410012101035',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade800,
                        ),
                      ),
                      dense: true,
                      visualDensity: VisualDensity.compact,
                    ),

                    // Email ListTile
                    ListTile(
                      leading: Icon(
                        Icons.email,
                        color: Colors.red.shade400,
                        size: 28,
                      ),
                      title: Text(
                        'abcdefgh@gmail.com',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade800,
                        ),
                      ),
                      dense: true,
                      visualDensity: VisualDensity.compact,
                    ),

                    // Phone ListTile
                    ListTile(
                      leading: Icon(
                        Icons.phone,
                        color: Colors.green.shade600,
                        size: 28,
                      ),
                      title: Text(
                        '+8801814-765162',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade800,
                        ),
                      ),
                      dense: true,
                      visualDensity: VisualDensity.compact,
                    ),

                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
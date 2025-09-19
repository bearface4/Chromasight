import 'package:flutter/material.dart';
import 'deu.dart'; // Import the DeuScreen
import 'pro.dart'; // Import the ProScreen
import 'tri.dart'; // Import the TriScreen

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ChromaSight',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: TypeScreen(),
    );
  }
}

class TypeScreen extends StatelessWidget {
  final bool disableBack;

  TypeScreen({this.disableBack = false});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: disableBack ? () async => false : null,
      child: Scaffold(
        body: Stack(
          children: [
            // Background image
            Positioned.fill(
              child: Image.asset(
                'lib/assets/ano.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                      child: Text('Background image not found',
                          style: TextStyle(color: Colors.white)));
                },
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  // Back button at the top left corner
                  Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 18.0, left: 25.0),
                      child: GestureDetector(
                        onTap: () {
                          // Check if navigation is allowed
                          if (!disableBack) {
                            Navigator.pop(context);
                          }
                        },
                        child: Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 100),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    child: Text(
                      'What type of Colorblind are you?',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            blurRadius: 10.0,
                            color: Colors.black.withOpacity(0.7),
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 50),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        physics: BouncingScrollPhysics(),
                        children: [
                          // Deuteranopia card
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => DeuScreen()),
                              );
                            },
                            child: colorBlindnessOption(
                              'Deuteranopia',
                              'lib/assets/deu.png',
                              'Difficulty perceiving green light...',
                              imageHeight: 240,
                              cardWidth: 250,
                              cardHeight: 100,
                              moveImageRight: true,
                              rightPadding: 5.0,
                            ),
                          ),
                          // Protanopia card
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ProScreen()),
                              );
                            },
                            child: colorBlindnessOption(
                              'Protanopia',
                              'lib/assets/pro.png',
                              'Difficulty seeing red colors.',
                              imageHeight: 150,
                              cardWidth: 250,
                              cardHeight: 100,
                              moveImageRight: false,
                              leftPadding: 70.0,
                              moveDescriptionDown: true,
                            ),
                          ),
                          // Tritanopia card
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => TriScreen()),
                              );
                            },
                            child: colorBlindnessOption(
                              'Tritanopia',
                              'lib/assets/deo.png',
                              'Difficulty distinguishing blue...',
                              imageHeight: 240,
                              cardWidth: 250,
                              cardHeight: 100,
                              moveImageRight: true,
                              rightPadding: 45.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 120),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget colorBlindnessOption(
      String title,
      String imagePath,
      String description, {
        double imageHeight = 120,
        double cardWidth = 230,
        double cardHeight = 240,
        bool moveImageRight = false,
        double rightPadding = 0.0,
        double leftPadding = 0.0,
        bool moveDescriptionDown = false,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Container(
        width: cardWidth,
        height: cardHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.black.withOpacity(0.6),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              spreadRadius: 1,
              blurRadius: 8,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: title == 'Protanopia' ? 4 : 8),
            Transform.translate(
              offset: Offset(0, title == 'Protanopia' ? -60.0 : 0.0),
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: EdgeInsets.only(left: leftPadding, right: rightPadding),
                child: Image.asset(
                  imagePath,
                  width: 150,
                  height: imageHeight,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.broken_image,
                      size: 100,
                      color: Colors.grey,
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Transform.translate(
                offset: Offset(0, moveDescriptionDown ? 45.0 : 0.0),
                child: Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[300],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

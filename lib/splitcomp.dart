import 'package:flutter/material.dart';

class SplitCompScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background image filling the entire screen
          Positioned.fill(
            child: Image.asset(
              'lib/assets/ano.png', // Background image path
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: Text(
                    'Background image not found',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                );
              },
            ),
          ),
          // Custom back button on top left
          Positioned(
            top: 30,
            left: 16,
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pop(context); // Navigate back when pressed
              },
            ),
          ),
          // Main content overlaid on top of the background
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 80), // Space from the top

                // Header: SPLIT COMPLEMENTARY
                buildHeader(context, 'SPLIT COMPLEMENTARY', Colors.white),

                SizedBox(height: 30), // Space between header and description

                // Description of split complementary color scheme
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Text(
                    'A split complementary color scheme involves using a base color and the two adjacent colors to its complementary. This creates a strong visual contrast but is more balanced than a straight complementary scheme.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                SizedBox(height: 20), // Space before the example

                // Example text
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Text(
                    'Example: Selecting Red (#FF0000), Blue-Green (#00FFFF), and Yellow-Green (#FFFF00) to display.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                SizedBox(height: 40), // Space before the color wheel image

                // Visual representation of split complementary colors (color wheel)
                Container(
                  padding: EdgeInsets.all(20), // Add padding to center the image
                  child: Image.asset(
                    'lib/assets/splitcomp.png', // Ensure this path is correct
                    width: 250,
                    height: 250,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Text(
                          'Image not found',
                          style: TextStyle(color: Colors.red, fontSize: 16),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Reusable header widget method styled like a button
  Widget buildHeader(BuildContext context, String text, Color textColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0), // Adjust padding
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Color(0xFF3C3B3B), // Background color of the header
          borderRadius: BorderRadius.circular(16), // Rounded corners
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 26, // Font size for the header
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5, // Space between letters
            ),
          ),
        ),
      ),
    );
  }
}

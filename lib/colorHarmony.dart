import 'package:flutter/material.dart';
import 'monoch.dart'; // Import the Monochromatic screen
import 'analogous.dart'; // Import the Analogous screen
import 'complementary.dart'; // Import the Complementary screen
import 'splitcomp.dart'; // Import the Split Complementary screen
import 'triadic.dart'; // Import the Triadic screen
import 'square.dart'; // Import the Square screen
import 'rectangle.dart'; // Import the Rectangle screen

class ColorHarmonyScreen extends StatelessWidget {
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
                    child: Text('Background image not found',
                        style: TextStyle(color: Colors.white)));
              },
            ),
          ),

          // Main content overlaid on top of the background
          SafeArea(
            child: SingleChildScrollView( // This makes the content scrollable
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: 100), // Space from the top

                  // Header: COLOR HARMONY (Styled like a button)
                  buildHeader(context, 'COLOR HARMONY', Colors.white),

                  SizedBox(height: 40), // Space between header and first button

                  // Button: Monochromatic
                  buildButton(context, 'Monochromatic', Colors.white, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MonochScreen()), // Direct to MonochScreen
                    );
                  }),

                  SizedBox(height: 20), // Space between buttons

                  // Button: Analogous
                  buildButton(context, 'Analogous', Colors.white, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AnalogousScreen()), // Direct to AnalogousScreen
                    );
                  }),

                  SizedBox(height: 20), // Space between buttons

                  // Button: Complementary
                  buildButton(context, 'Complementary', Colors.white, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ComplementaryScreen()), // Direct to ComplementaryScreen
                    );
                  }),

                  SizedBox(height: 20), // Space between buttons

                  // Button: Split Complementary
                  buildButton(context, 'Split Complementary', Colors.white, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SplitCompScreen()), // Direct to SplitCompScreen
                    );
                  }),

                  SizedBox(height: 20), // Space between buttons

                  // Button: Triadic
                  buildButton(context, 'Triadic', Colors.white, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => TriadicScreen()), // Direct to TriadicScreen
                    );
                  }),

                  SizedBox(height: 20), // Space between buttons

                  // Button: Square
                  buildButton(context, 'Square', Colors.white, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SquareScreen()), // Direct to SquareScreen
                    );
                  }),

                  SizedBox(height: 20), // Space between buttons

                  // Button: Rectangle
                  buildButton(context, 'Rectangle', Colors.white, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RectangleScreen()), // Direct to RectangleScreen
                    );
                  }),

                  SizedBox(height: 20), // Extra padding to ensure smooth scrolling
                ],
              ),
            ),
          ),

          // Back button at the top-left of the screen
          Positioned(
            top: 30,
            left: 16,
            child: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(context); // Navigate back to the previous screen
              },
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
          color: Color(0xFF3C3B3B), // Same background color as the buttons
          borderRadius: BorderRadius.circular(16), // Rounded corners
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 26, // Slightly larger font size for the header
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5, // Space between letters
            ),
          ),
        ),
      ),
    );
  }

  // Reusable button widget method
  Widget buildButton(BuildContext context, String text, Color textColor, VoidCallback onPressed) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0), // Adjust padding
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          primary: Color(0xFF3C3B3B), // Button background color (matches the image design)
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // Rounded corners
          ),
          padding: EdgeInsets.symmetric(vertical: 20), // Adjust button height
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 20, // Adjust font size for the button
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5, // Space between letters
            ),
          ),
        ),
      ),
    );
  }
}

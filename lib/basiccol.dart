import 'package:flutter/material.dart';
import 'colwheel.dart'; // Import for The Color Wheel screen
import 'colormod.dart'; // Import for Color Models screen
import 'color_properties.dart'; // Import for Color Properties screen

class BasicColorTheoryScreen extends StatelessWidget {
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

          // Back button positioned at the top left
          Positioned(
            top: 30,
            left: 16,
            child: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: Colors.white,
              ),
              onPressed: () {
                Navigator.of(context).pop(); // Navigate back
              },
            ),
          ),

          // Main content overlaid on top of the background
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 130), // Space from the top

                // Header: BASIC COLOR THEORY (Styled like a button)
                buildHeader(context, 'BASIC COLOR THEORY', Colors.white),

                SizedBox(height: 70), // Space between header and first button

                // Button 1: THE COLOR WHEEL (Clickable)
                buildButton(context, 'THE COLOR WHEEL', Colors.white, () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ColorWheelScreen()), // Navigate to ColorWheelScreen
                  );
                }),

                SizedBox(height: 30), // Space between buttons

                // Button 2: COLOR MODELS (Clickable)
                buildButton(context, 'COLOR MODELS', Colors.white, () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ColorModelsScreen()), // Navigate to ColorModelsScreen
                  );
                }),

                SizedBox(height: 30), // Space between buttons

                // Button 3: COLOR PROPERTIES (Clickable)
                buildButton(context, 'COLOR PROPERTIES', Colors.white, () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ColorPropertiesScreen()), // Navigate to ColorPropertiesScreen
                  );
                }),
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
  Widget buildButton(BuildContext context, String text, Color textColor, VoidCallback? onPressed) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0), // Adjust padding
      child: ElevatedButton(
        onPressed: onPressed != null ? onPressed : null, // Disable the button if onPressed is null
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

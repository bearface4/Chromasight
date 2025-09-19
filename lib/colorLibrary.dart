import 'package:flutter/material.dart';
import 'colorPicker.dart'; // Import the ColorPicker screen
import 'colorHarmony.dart'; // Import the ColorHarmony screen
import 'basiccol.dart'; // Import the Basic Color Theory screen
import 'colorpsych.dart'; // Import the Color Psychology screen

class ColorLibraryScreen extends StatelessWidget {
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
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pop(context); // Navigate back to the previous screen
              },
            ),
          ),

          // Main content overlaid on top of the background
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 130), // Space from the top

                // Header: COLOR LIBRARY (Styled like a button)
                buildHeader(context, 'COLOR LIBRARY', Colors.white),

                SizedBox(height: 70), // Space between header and first button

                // Button 1: COLOR PICKER
                buildButton(context, 'COLOR PICKER', Colors.white, () {
                  // Navigate to ColorPickerScreen when COLOR PICKER is pressed
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ColorPickerScreen()),
                  );
                }),

                SizedBox(height: 30), // Space between buttons

                // Button 2: COLOR HARMONY
                buildButton(context, 'COLOR HARMONY', Colors.white, () {
                  // Navigate to ColorHarmonyScreen when COLOR HARMONY is pressed
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ColorHarmonyScreen()),
                  );
                }),

                SizedBox(height: 30), // Space between buttons

                // Button 3: BASIC COLOR THEORY
                buildButton(context, 'BASIC COLOR THEORY', Colors.white, () {
                  // Navigate to Basic Color Theory screen when button is pressed
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => BasicColorTheoryScreen()),
                  );
                }),

                SizedBox(height: 30), // Space between buttons

                // Button 4: COLOR PSYCHOLOGY (Now clickable)
                buildButton(context, 'COLOR PSYCHOLOGY', Colors.white, () {
                  // Navigate to ColorPsychologyScreen when COLOR PSYCHOLOGY is pressed
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ColorPsychologyScreen()),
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

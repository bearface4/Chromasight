import 'package:flutter/material.dart';

class SquareScreen extends StatelessWidget {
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

          // Back button at the top left corner
          Positioned(
            top: 30,
            left: 16,
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),

          // Main content overlaid on top of the background
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 80), // Space from the top

                // Header: SQUARE
                buildHeader(context, 'SQUARE', Colors.white),

                SizedBox(height: 30), // Space between header and description

                // Description of square color scheme
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Text(
                    'A square color scheme uses four colors evenly spaced around the color wheel. It is similar to the rectangle but offers a more balanced and symmetrical approach.',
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
                    'Example: Selecting Red (#FF0000), Yellow-Green (#9ACD32), Blue (#0000FF), and Orange (#FFA500) to display.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                SizedBox(height: 40), // Space before the color wheel image

                // Visual representation of square colors (color wheel)
                Container(
                  padding: EdgeInsets.all(20), // Add padding to center the image
                  child: Image.asset(
                    'lib/assets/square.png', // Ensure this path is correct
                    width: 250,
                    height: 250,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                          child: Text('Image not found',
                              style: TextStyle(color: Colors.red)));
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
}

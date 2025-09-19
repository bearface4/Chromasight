import 'package:flutter/material.dart';

class MonochScreen extends StatelessWidget {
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

          // Back button at the top
          Positioned(
            top: 30, // Adjust as needed to fit within your layout
            left: 16,
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),

          // Main content overlaid on top of the background
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 100), // Space from the top

                // Header: Monochromatic (Styled like a button)
                buildHeader(context, 'MONOCHROMATIC', Colors.white),

                SizedBox(height: 40), // Space between header and description

                // Description of the Monochromatic color scheme
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    'A monochromatic color scheme uses different shades, tints, and tones of a single color.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),

                SizedBox(height: 20), // Space between description and example

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    'Example: Selecting different shades of Blue (#0000FF) and displaying them from light to dark.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),

                SizedBox(height: 40), // Space between example text and image

                // Display the monochromatic example image instead of color bars
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Image.asset(
                    'lib/assets/monoch.png', // Replace with your image path
                    height: 200, // Adjust the height of the image
                    fit: BoxFit.contain, // Adjust to fit the image properly
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                          child: Text('Image not found',
                              style: TextStyle(color: Colors.white)));
                    },
                  ),
                ),

                // Optional extra space at the bottom
                SizedBox(height: 20),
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

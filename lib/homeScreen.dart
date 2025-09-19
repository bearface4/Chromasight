import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Google Fonts package
import 'aware.dart'; // Import the aware.dart file

class homeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image (Pattern)
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('lib/assets/back.png'), // Background image
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Central Content Moved Up with Padding
          Padding(
            padding: const EdgeInsets.only(bottom: 100), // Move content up by 100 pixels
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Centered Logo
                  Image.asset(
                    'lib/assets/logo.png', // Colorful logo image
                    width: 220,
                    height: 220,
                  ),

                  SizedBox(height: 20),

                  // "CHROMASIGHT" Title Text with League Spartan Font
                  Text(
                    'CHROMASIGHT',
                    style: GoogleFonts.leagueSpartan(
                      textStyle: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 2.0,
                      ),
                    ),
                  ),

                  SizedBox(height: 10),

                  // Subtitle Text
                  Text(
                    'Discover a world of color like never before',
                    style: TextStyle(
                      fontFamily: 'Arial',
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Positioned Avatar Image at Bottom-Right
          Positioned(
            top: 470, // Positioned at the bottom
            left: 160, // Positioned to the right
            child: Image.asset(
              'lib/assets/1st page.png', // The person image
              width: 550, // Original specified width for large avatar
              height: 550, // Original specified height for large avatar
            ),
          ),

          // Align Get Started Button at the Bottom of the Screen
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40), // Added vertical padding
              child: SizedBox(
                width: double.infinity, // Full width button
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => aware()), // Navigate to aware.dart
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent, // Transparent background
                    side: BorderSide(color: Colors.white), // White border
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15), // Padding for better sizing
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // Rounded corners
                    ),
                  ),
                  child: Text(
                    'Get Started',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white, // White text color
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

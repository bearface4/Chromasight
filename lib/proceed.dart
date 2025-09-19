import 'package:flutter/material.dart';
import 'ishihara.dart'; // Import the Ishihara screen

class ProceedScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image filling the entire screen
          Positioned.fill(
            child: Image.asset(
              'lib/assets/ano.png', // Background image path from previous screens
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Center(
                    child: Text('Background image not found',
                        style: TextStyle(color: Colors.white)));
              },
            ),
          ),
          // Back Button Positioned at the top-left
          Positioned(
            top: 30, // Adjust the top position
            left: 16, // Align to the left
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pop(context); // Navigate back to the previous screen
              },
            ),
          ),
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Spacer(flex: 2), // Adds space at the top
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.0), // Margin for left/right spacing
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.7), // Background with transparency
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: EdgeInsets.all(20), // Padding inside the text box
                  child: Text(
                    'We will now proceed with an Ishihara test consisting of 15 questions to determine the type of color blindness you may have.',
                    style: TextStyle(
                      fontSize: 18, // Adjusted for readability
                      color: Colors.white, // White text for contrast
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center, // Center text alignment
                  ),
                ),
                SizedBox(height: 30), // Space between text and button
                // Styling the button to match UI
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12), // Rounded corners for the button
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2), // Soft shadow for depth
                        spreadRadius: 3,
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      // Navigate to Ishihara screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => IshiharaTestScreen(),
                        ),
                      );
                    },
                    child: Text(
                      'Proceed',
                      style: TextStyle(
                        fontSize: 18, // Match the button text style
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black.withOpacity(0.9), // Button background similar to UI
                      padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15), // Button padding
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12), // Rounded corners
                      ),
                    ),
                  ),
                ),
                Spacer(flex: 1), // Adds space between button and character
                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 70.0, bottom: 20.0), // Adjust padding to place character
                    child: Image.asset(
                      'lib/assets/ishihara.png', // Path to your character image
                      height: 300, // Enlarge the image size
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.broken_image,
                          size: 100,
                          color: Colors.grey,
                        ); // Placeholder if the image is missing
                      },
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

import 'package:flutter/material.dart';
import 'type.dart'; // Import the type.dart screen
import 'proceed.dart'; // Import the proceed.dart screen

class aware extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'lib/assets/ano.png', // Your background image path
              fit: BoxFit.cover,
            ),
          ),
          // Back Button
          Positioned(
            top: 30, // Adjust the top position
            left: 16, // Adjust the left position
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pop(context); // Navigate back to the previous screen
              },
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Spacer(flex: 3), // Add more flexible space to push the question down

                  // Container for the Question Text
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Color(0xFF2B3034), // Background color #2b3034
                      borderRadius: BorderRadius.circular(15), // Rounded corners
                    ),
                    child: Text(
                      'Are you aware of which specific type of color blindness you experience?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  SizedBox(height: 20), // Reduced spacing between the question and buttons

                  // Horizontal Alignment of Yes and No Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Yes Button
                      ElevatedButton(
                        onPressed: () {
                          // Navigate to type.dart when "Yes" is clicked
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => TypeScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent, // Make the button transparent
                          side: BorderSide(color: Colors.white), // Add a white border
                          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          'Yes',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),

                      // No Button
                      ElevatedButton(
                        onPressed: () {
                          // Navigate to proceed.dart when "No" is clicked
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ProceedScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent, // Make the button transparent
                          side: BorderSide(color: Colors.white), // Add a white border
                          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          'No',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10), // Reduced space between buttons and avatar

                  // Avatar with Color Squares
                  Image.asset(
                    'lib/assets/2nd page.png', // Your avatar and squares image
                    height: 400, // Adjusted height to fit proportionally
                    width: 400,  // Adjusted width to fit proportionally
                  ),

                  Spacer(flex: 1), // Flexible space at the bottom for balance
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

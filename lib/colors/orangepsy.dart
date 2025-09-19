import 'package:flutter/material.dart';

class OrangePsyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image filling the entire screen
          Positioned.fill(
            child: Image.asset(
              'lib/assets/ano.png', // Ensure this path is correct
              fit: BoxFit.cover, // Ensures the image fits the entire screen
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: Text(
                    'Background image not found',
                    style: TextStyle(color: Colors.white),
                  ),
                );
              },
            ),
          ),

          // SafeArea content
          SafeArea(
            child: Stack(
              children: [
                // Main content
                ListView(
                  padding: const EdgeInsets.all(20.0),
                  children: [
                    SizedBox(height: 50), // Spacing to move contents down

                    // Orange text section
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey[800],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          'ORANGE',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    // Large orange color block
                    Container(
                      width: double.infinity,
                      height: 150,
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    SizedBox(height: 30),

                    // Container wrapping all the text sections
                    Container(
                      padding: EdgeInsets.all(20), // Padding inside the container
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.8), // Dark background with slight opacity
                        borderRadius: BorderRadius.circular(20), // Rounded corners
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Hex Code
                          buildInfoSection('HEX CODE:', '#FFA500'),

                          SizedBox(height: 20),

                          // RGB Values
                          buildInfoSection('RGB VALUES:', '(255, 165, 0)'),

                          SizedBox(height: 20),

                          // CMYKW Values
                          buildInfoSection('CMYKW VALUES:', '(0%, 35%, 100%, 0%)'),

                          SizedBox(height: 20),

                          // Emotion
                          buildInfoSection(
                              'EMOTION:', 'Orange is often associated with energy, enthusiasm, warmth, and creativity.'),

                          SizedBox(height: 20),

                          // Impact
                          buildInfoSection(
                              'IMPACT:',
                              'It can evoke feelings of excitement and warmth, stimulating mental activity and encouraging social interaction. Orange is often perceived as a friendly and inviting color, making it effective in promoting engagement.'),
                        ],
                      ),
                    ),
                  ],
                ),

                // Back button
                Positioned(
                  top: 10,
                  left: 10,
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context); // Navigates back to the previous screen
                    },
                    icon: Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 30,
                    ),
                    tooltip: 'Back',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Updated method to build each info section with the desired container styling
  Widget buildInfoSection(String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        SizedBox(height: 5),
        Text(
          description,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

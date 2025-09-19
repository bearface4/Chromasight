import 'package:flutter/material.dart';

class MagentaPsyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image filling the entire screen
          Positioned.fill(
            child: Image.asset(
              'lib/assets/ano.png', // Ensure this path is correct
              fit: BoxFit.cover,    // Ensures the image fits the entire screen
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

          // Main content overlaid on top of the background
          SafeArea(
            child: Stack(
              children: [
                // Main content
                ListView(
                  padding: const EdgeInsets.all(20.0),
                  children: [
                    SizedBox(height: 50), // Add this line to move contents down

                    // Magenta text section
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey[800],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          'MAGENTA',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    // Large magenta color block
                    Container(
                      width: double.infinity,
                      height: 150,
                      decoration: BoxDecoration(
                        color: Color(0xFFFF00FF), // Magenta color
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
                          buildInfoSection('HEX CODE:', '#FF00FF'),

                          SizedBox(height: 20),

                          // RGB Values
                          buildInfoSection('RGB VALUES:', '(255, 0, 255)'),

                          SizedBox(height: 20),

                          // CMYKW Values
                          buildInfoSection('CMYKW VALUES:', '(0%, 100%, 0%, 0%)'),

                          SizedBox(height: 20),

                          // Emotion
                          buildInfoSection('EMOTION:', 'Magenta is often associated with creativity, innovation, and emotional balance.'),

                          SizedBox(height: 20),

                          // Impact
                          buildInfoSection(
                              'IMPACT:',
                              'It evokes feelings of inspiration and imagination. As a color that combines the passion of red and the calmness of blue, magenta can stimulate both emotional and creative responses.'),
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

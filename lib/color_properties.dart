import 'package:flutter/material.dart';

class ColorPropertiesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF3C3B3B), // Match the background color
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); // Navigate back to the previous screen
          },
        ),
        elevation: 0, // No shadow for a clean look
      ),
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background image filling the entire screen
          Positioned.fill(
            child: Image.asset(
              'lib/assets/back.png', // Background image path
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
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 30), // Space from the top

                    // Header: COLOR PROPERTIES
                    buildHeader(context, 'COLOR PROPERTIES', Colors.white),

                    SizedBox(height: 30), // Space between header and content

                    // Intro text about color properties
                    buildSectionContent(
                        'Color properties describe the characteristics of colors, helping us understand and manipulate them effectively in design, art, and various visual applications. The main properties of color include Hue, Saturation, and Lightness (or Brightness).'),

                    SizedBox(height: 30), // Space between intro and first section

                    // Section: HUE
                    buildSectionTitle('HUE', Colors.white),
                    buildSectionContent(
                        'Hue refers to the name of a color, such as red, blue, green, or yellow. It represents the type of color. \n\nHue is determined by the position of the color on the color wheel, measured in degrees from 0° to 360°.\n\nExample:\n• 0° is red,\n• 120° is green,\n• 240° is blue.'),

                    SizedBox(height: 20), // Space between sections

                    // Section: SATURATION
                    buildSectionTitle('SATURATION', Colors.white),
                    buildSectionContent(
                        'Saturation describes the intensity or purity of a color. It indicates how vivid or muted a color appears.\n\nSaturation is usually represented as a percentage:\n• 0% Saturation: The color is completely desaturated, appearing gray.\n• 100% Saturation: The color is fully vivid and pure.\n\nHigher saturation leads to more vibrant colors, while lower saturation results in softer, more subdued tones.\n\nExample: A bright, pure blue has high saturation, while a pastel blue has lower saturation.'),

                    SizedBox(height: 20), // Space between sections

                    // Section: BRIGHTNESS
                    buildSectionTitle('BRIGHTNESS', Colors.white),
                    buildSectionContent(
                        'Brightness (or lightness) refers to the perceived amount of light a color reflects. It describes how light or dark a color appears.\n\nLightness is typically measured from 0% to 100%:\n• 0% Lightness: Completely dark (black).\n• 100% Lightness: Completely light (white).'),

                    SizedBox(height: 30), // Extra padding at the bottom
                  ],
                ),
              ),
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

  // Reusable section title method
  Widget buildSectionTitle(String title, Color textColor) {
    return Text(
      title,
      style: TextStyle(
        color: textColor,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.5,
      ),
    );
  }

  // Reusable section content method
  Widget buildSectionContent(String content) {
    return Text(
      content,
      style: TextStyle(
        color: Colors.white,
        fontSize: 16,
        height: 1.5, // Line height for better readability
      ),
    );
  }
}

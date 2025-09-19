import 'package:flutter/material.dart';

class ColorModelsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF3C3B3B), // Matching the header background color
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        elevation: 0, // Removes the shadow under the AppBar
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: 30), // Space from the top

                  // Header: COLOR MODELS (with a background container)
                  buildHeader(context, 'COLOR MODELS', Colors.white), // Header

                  SizedBox(height: 30), // Space between header and description

                  // Description of color models
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30.0),
                    child: Text(
                      'Color models are systems used to represent colors in a standardized way, allowing for consistent color reproduction across different mediums. The two most common color models are RGB and CMYK.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  SizedBox(height: 20), // Space before the sections

                  // RGB Color Model Section
                  buildSectionTitle(context, 'RGB COLOR MODEL'),
                  buildSectionContent(
                    context,
                    'RGB stands for Red, Green, and Blue. It is an additive color model used primarily for digital displays, such as computer monitors and televisions.'
                        '\n\nColors are created by combining different intensities of the three primary colors (red, green, and blue). When these colors are mixed together, they create a wide spectrum of colors.'
                        '\n\nApplications: Used in web design, digital art, photography, and any medium that uses light to create color.',
                  ),

                  // CMYK Color Model Section
                  buildSectionTitle(context, 'CMYK COLOR MODEL'),
                  buildSectionContent(
                    context,
                    'CMYK stands for Cyan, Magenta, Yellow, and Key (Black). It is a subtractive color model used in color printing.'
                        '\n\nColors are created by subtracting varying percentages of light absorbed by the inks (cyan, magenta, yellow, and black). As colors are added, the result becomes darker.'
                        '\n\nApplications: Used in printing materials like brochures, magazines, and packaging.',
                  ),

                  // HSL Color Model Section
                  buildSectionTitle(context, 'HSL COLOR MODEL'),
                  buildSectionContent(
                    context,
                    'HSL stands for Hue, Saturation, and Lightness. This model describes colors in a way that corresponds more closely to human perception.'
                        '\n\n• Hue: The type of color (measured in degrees on a color wheel, from 0° to 360°).'
                        '\n• Saturation: The intensity or purity of the color (0% is gray, 100% is the full color).'
                        '\n• Lightness: The brightness of the color (0% is black, 100% is white).',
                  ),

                  // Temperature Section
                  buildSectionTitle(context, 'TEMPERATURE'),
                  buildSectionContent(
                    context,
                    'Temperature in color refers to the warm or cool quality of a color. Warm colors (like red, orange, and yellow) evoke feelings of warmth and energy, while cool colors (like blue, green, and purple) suggest calmness and tranquility.'
                        '\n\n• Warm Colors: These colors are typically located on the right side of the color wheel, ranging from red through yellow. They are associated with fire, sunlight, and heat.'
                        '\n• Cool Colors: These colors are on the left side of the color wheel, ranging from blue through green. They are associated with water, sky, and shade.'
                        '\n\nEmotional Response: Warm colors tend to energize and create feelings of excitement or passion, making them suitable for attention-grabbing elements. Cool colors, on the other hand, can have a calming effect, making them ideal for restful environments or designs that require a sense of serenity.',
                  ),

                  // Transparency Section
                  buildSectionTitle(context, 'TRANSPARENCY'),
                  buildSectionContent(
                    context,
                    'Transparency refers to the property of a color or material that allows light to pass through it. Transparent colors can show what is behind them, while opaque colors do not allow any light to pass through.'
                        '\n\nTransparent colors can create interesting visual effects when layered over other colors, allowing for depth, complexity, and a sense of dimension. This technique is often used in painting and graphic design.'
                        '\n\nTransparency can also influence the overall mood of a design. For instance, transparent colors can give a light and airy feeling, while opaque colors may convey solidity and stability.',
                  ),

                  SizedBox(height: 30), // Extra padding at the end
                ],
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
  Widget buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 10.0),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.left,
      ),
    );
  }

  // Reusable section content method
  Widget buildSectionContent(BuildContext context, String content) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0),
      child: Text(
        content,
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          height: 1.5,
        ),
        textAlign: TextAlign.left,
      ),
    );
  }
}

import 'package:flutter/material.dart';

class ColorWheelScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF3C3B3B),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0, // Remove shadow for seamless look
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Colors.white, // Set color to white for visibility
          ),
          onPressed: () {
            Navigator.pop(context); // Navigate back when pressed
          },
        ),
      ),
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 30), // Space from the top

                  // Header: THE COLOR WHEEL
                  buildHeader(context, 'THE COLOR WHEEL', Colors.white),

                  // Description
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
                    child: Text(
                      'A color wheel is a circular diagram that represents the relationships between colors. It is designed to visually organize colors and show how they interact with each other.',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8), // Softer text color
                        fontSize: 16,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  SizedBox(height: 30), // Space between description and color wheel image

                  // Color Wheel Image
                  Image.asset(
                    'lib/assets/colwheel.png', // Color wheel image path
                    width: 250,
                    height: 250,
                    fit: BoxFit.contain,
                  ),

                  SizedBox(height: 30), // Space between color wheel and primary colors

                  // Primary Colors
                  buildSectionTitle(context, 'Primary Colors'),
                  buildColorRow([
                    buildColorCircle(Colors.blue, 'BLUE'),
                    buildColorCircle(Colors.red, 'RED'),
                    buildColorCircle(Colors.yellow, 'YELLOW'),
                  ]),

                  SizedBox(height: 30), // Space between primary and secondary colors

                  // Secondary Colors
                  buildSectionTitle(context, 'Secondary Colors'),
                  buildColorRow([
                    buildColorCircle(Colors.orange, 'ORANGE'),
                    buildColorCircle(Colors.green, 'GREEN'),
                    buildColorCircle(Colors.purple, 'PURPLE'),
                  ]),

                  SizedBox(height: 30), // Space between secondary and tertiary colors

                  // Tertiary Colors
                  buildSectionTitle(context, 'Tertiary Colors'),
                  buildColorRow([
                    buildColorCircle(Color(0xFFFF5733), 'VERMILLION'),
                    buildColorCircle(Color(0xFFFFC300), 'AMBER'),
                    buildColorCircle(Color(0xFFDAF7A6), 'CHARTREUSE'),
                  ]),
                  buildColorRow([
                    buildColorCircle(Color(0xFF008080), 'TEAL'),
                    buildColorCircle(Color(0xFF800080), 'VIOLET'),
                    buildColorCircle(Color(0xFFFF00FF), 'MAGENTA'),
                  ]),

                  SizedBox(height: 40), // Space at the bottom
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper method to build the header
  Widget buildHeader(BuildContext context, String text, Color textColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Color(0xFF3C3B3B),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              spreadRadius: 3,
              blurRadius: 5,
              offset: Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 26,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ),
    );
  }

  // Helper method to build section title
  Widget buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  // Helper method to build a row of color circles with labels
  Widget buildColorRow(List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: children,
      ),
    );
  }

  // Helper method to build an individual color circle with a label
  Widget buildColorCircle(Color color, String label) {
    return Column(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.6),
                spreadRadius: 1,
                blurRadius: 8,
              ),
            ],
          ),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:newchromasight/colors/bluepsy.dart';
import 'package:newchromasight/colors/redpsy.dart';
import 'package:newchromasight/colors/yellowpsy.dart';
import 'package:newchromasight/colors/greenpsy.dart';
import 'package:newchromasight/colors/orangepsy.dart';
import 'package:newchromasight/colors/purplepsy.dart';
import 'package:newchromasight/colors/vermillionpsy.dart';
import 'package:newchromasight/colors/amberpsy.dart';
import 'package:newchromasight/colors/chartreusepsy.dart';
import 'package:newchromasight/colors/tealpsy.dart';
import 'package:newchromasight/colors/violetpsy.dart';
import 'package:newchromasight/colors/magentapsy.dart';
import 'package:newchromasight/colors/pinkpsy.dart';
import 'package:newchromasight/colors/brownpsy.dart';
import 'package:newchromasight/colors/graypsy.dart';
import 'package:newchromasight/colors/blackpsy.dart';
import 'package:newchromasight/colors/whitepsy.dart';
import 'package:newchromasight/colors/silverpsy.dart';
import 'package:newchromasight/colors/goldpsy.dart'; // Import the GoldPsyScreen

class ColorPsychologyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF3C3B3B),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          // Background image filling the entire screen
          Positioned.fill(
            child: Image.asset(
              'lib/assets/back.png', // Ensure this path is correct
              fit: BoxFit.cover,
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
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
              children: [
                SizedBox(height: 30), // Space from the top

                // Header: COLOR PSYCHOLOGY
                buildHeader('COLOR PSYCHOLOGY', Colors.white),

                SizedBox(height: 20), // Space between header and description

                // Description of Color Psychology
                Text(
                  'Color Psychology is the study of how colors affect human behavior, emotions, and perceptions. Different colors can evoke various feelings and responses, making color choice crucial in design, branding, marketing, and art. Understanding color psychology helps creators choose colors that align with the desired message or emotional impact.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 30), // Space before the color sections

                // Primary Colors Section
                buildColorSection('PRIMARY COLORS', [
                  buildColorCircle(context, Colors.blue, 'BLUE'),    // BLUE is clickable
                  buildColorCircle(context, Colors.red, 'RED'),      // RED is clickable
                  buildColorCircle(context, Colors.yellow, 'YELLOW'), // YELLOW is clickable
                ]),

                SizedBox(height: 30), // Space before secondary colors

                // Secondary Colors Section
                buildColorSection('SECONDARY COLORS', [
                  buildColorCircle(context, Colors.green, 'GREEN'),   // GREEN is clickable
                  buildColorCircle(context, Colors.orange, 'ORANGE'), // ORANGE is clickable
                  buildColorCircle(context, Colors.purple, 'PURPLE'), // PURPLE is clickable
                ]),

                SizedBox(height: 30), // Space before tertiary colors

                // Tertiary Colors Section (Using Wrap instead of GridView)
                buildColorSection('TERTIARY COLORS', [
                  buildColorCircle(context, Colors.redAccent, 'VERMILLION'),  // VERMILLION is clickable
                  buildColorCircle(context, Colors.amber, 'AMBER'),            // AMBER is clickable
                  buildColorCircle(context, Colors.lime, 'CHARTREUSE'),        // CHARTREUSE is clickable
                  buildColorCircle(context, Colors.teal, 'TEAL'),              // TEAL is clickable
                  buildColorCircle(context, Colors.deepPurpleAccent, 'VIOLET'), // VIOLET is clickable
                  buildColorCircle(context, Colors.pinkAccent, 'MAGENTA'),     // MAGENTA is clickable
                ], isTertiary: true),

                SizedBox(height: 30), // Space before common colors

                // Common Colors Section
                buildColorSection('COMMON COLORS', [
                  buildColorCircle(context, Colors.pink[300]!, 'PINK'),  // PINK is clickable
                  buildColorCircle(context, Colors.brown, 'BROWN'),      // BROWN is clickable
                  buildColorCircle(context, Colors.grey, 'GRAY'),        // GRAY is clickable
                  buildColorCircle(context, Colors.black, 'BLACK'),      // BLACK is clickable
                  buildColorCircle(context, Colors.white, 'WHITE'),      // WHITE is clickable
                  buildColorCircle(context, Colors.grey[400]!, 'SILVER'),// SILVER is clickable
                  buildColorCircle(context, Colors.amber[700]!, 'GOLD'), // GOLD is clickable
                ]),

                SizedBox(height: 30), // Extra padding for scrolling
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Reusable header widget method
  Widget buildHeader(String text, Color textColor) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Color(0xFF3C3B3B),
        borderRadius: BorderRadius.circular(16),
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
    );
  }

  // Reusable color circle method
  Widget buildColorCircle(BuildContext context, Color color, String colorName) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(height: 10), // Space between circle and text
        buildColorButton(context, colorName),
      ],
    );
  }

  // Reusable button method for color names
  Widget buildColorButton(BuildContext context, String colorName) {
    return ElevatedButton(
      onPressed: () {
        if (colorName == 'BLUE') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => BluePsyScreen()));
        } else if (colorName == 'RED') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => RedPsyScreen()));
        } else if (colorName == 'YELLOW') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => YellowPsyScreen()));
        } else if (colorName == 'GREEN') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => GreenPsyScreen()));
        } else if (colorName == 'ORANGE') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => OrangePsyScreen()));
        } else if (colorName == 'PURPLE') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => PurplePsyScreen()));
        } else if (colorName == 'VERMILLION') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => VermillionPsyScreen()));
        } else if (colorName == 'AMBER') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => AmberPsyScreen()));
        } else if (colorName == 'CHARTREUSE') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => ChartreusePsyScreen()));
        } else if (colorName == 'TEAL') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => TealPsyScreen()));
        } else if (colorName == 'VIOLET') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => VioletPsyScreen()));
        } else if (colorName == 'MAGENTA') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => MagentaPsyScreen()));
        } else if (colorName == 'PINK') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => PinkPsyScreen()));
        } else if (colorName == 'BROWN') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => BrownPsyScreen()));
        } else if (colorName == 'GRAY') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => GrayPsyScreen()));
        } else if (colorName == 'BLACK') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => BlackPsyScreen()));
        } else if (colorName == 'WHITE') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => WhitePsyScreen()));
        } else if (colorName == 'SILVER') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => SilverPsyScreen()));
        } else if (colorName == 'GOLD') {
          // Navigate to GoldPsyScreen when GOLD is clicked
          Navigator.push(context, MaterialPageRoute(builder: (context) => GoldPsyScreen()));
        } else {
          print('$colorName button pressed');
        }
      },
      style: ElevatedButton.styleFrom(
        primary: Color(0xFF3C3B3B),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      child: Text(
        colorName,
        style: TextStyle(
          color: Colors.white,
          fontSize: 12,
        ),
      ),
    );
  }

  // Reusable section builder for colors
  Widget buildColorSection(String title, List<Widget> colors, {bool isTertiary = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Section Title
        Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 10),

        // Color Circles
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 20,
          runSpacing: 20,
          children: colors,
        ),
      ],
    );
  }
}

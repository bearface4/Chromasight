import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

class ColorPickerScreen extends StatefulWidget {
  @override
  _ColorPickerScreenState createState() => _ColorPickerScreenState();
}

class _ColorPickerScreenState extends State<ColorPickerScreen> {
  Color _currentColor = Colors.blue; // Initial color
  String _rgbValue = "";
  String _hexValue = "";
  String _cmykValue = "";
  String _complementaryColor = "";
  String _analogousColor = "";
  String _triadicColor = "";

  final Map<Color, String> _namedColors = {
    Colors.red: 'Red',
    Colors.green: 'Green',
    Colors.blue: 'Blue',
    Colors.yellow: 'Yellow',
    Colors.cyan: 'Cyan',
    Colors.purple: 'Purple',
    Colors.black: 'Black',
    Colors.white: 'White',
    Colors.grey: 'Grey',
    Colors.orange: 'Orange',
    Colors.pink: 'Pink',
    Color(0xFFFF00FF): 'Magenta',
    Colors.brown: 'Brown',
  };

  @override
  void initState() {
    super.initState();
    _updateColorInfo(_currentColor); // Set initial color info
  }

  // Method to convert RGB color to CMYK
  String _rgbToCmyk(Color color) {
    double r = color.red / 255;
    double g = color.green / 255;
    double b = color.blue / 255;

    double k = 1 - [r, g, b].reduce((a, b) => a > b ? a : b);
    double c = (1 - r - k) / (1 - k);
    double m = (1 - g - k) / (1 - k);
    double y = (1 - b - k) / (1 - k);

    return "C: ${c.toStringAsFixed(2)}, M: ${m.toStringAsFixed(2)}, Y: ${y.toStringAsFixed(2)}, K: ${k.toStringAsFixed(2)}";
  }

  // Method to calculate complementary color
  Color _getComplementaryColor(Color color) {
    return Color.fromARGB(255, 255 - color.red, 255 - color.green, 255 - color.blue);
  }

  // Method to get analogous colors
  List<Color> _getAnalogousColors(Color color) {
    HSVColor hsvColor = HSVColor.fromColor(color);
    double hue1 = (hsvColor.hue + 30) % 360;
    double hue2 = (hsvColor.hue - 30) % 360;

    return [
      HSVColor.fromAHSV(hsvColor.alpha, hue1, hsvColor.saturation, hsvColor.value).toColor(),
      HSVColor.fromAHSV(hsvColor.alpha, hue2, hsvColor.saturation, hsvColor.value).toColor()
    ];
  }

  // Method to get triadic colors
  List<Color> _getTriadicColors(Color color) {
    HSVColor hsvColor = HSVColor.fromColor(color);
    double hue1 = (hsvColor.hue + 120) % 360;
    double hue2 = (hsvColor.hue + 240) % 360;

    return [
      HSVColor.fromAHSV(hsvColor.alpha, hue1, hsvColor.saturation, hsvColor.value).toColor(),
      HSVColor.fromAHSV(hsvColor.alpha, hue2, hsvColor.saturation, hsvColor.value).toColor()
    ];
  }

  // Update all color info based on selected color
  void _updateColorInfo(Color color) {
    setState(() {
      _currentColor = color;
      _rgbValue = "R: ${color.red}, G: ${color.green}, B: ${color.blue}";
      _hexValue = "#${color.value.toRadixString(16).substring(2).toUpperCase()}";
      _cmykValue = _rgbToCmyk(color);
      _complementaryColor = _formatColor(_getComplementaryColor(color));
      _analogousColor = _getAnalogousColors(color).map((c) => _formatColor(c)).join(", ");
      _triadicColor = _getTriadicColors(color).map((c) => _formatColor(c)).join(", ");
    });
  }

  // Helper method to format color as either a named color or HEX value
  String _formatColor(Color color) {
    return _namedColors[color] ?? "#${color.value.toRadixString(16).substring(2).toUpperCase()}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'lib/assets/ano.png', // Replace with your background image path
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Center(child: Text('Background image not found', style: TextStyle(color: Colors.white)));
              },
            ),
          ),
          // Back button at the top left
          Positioned(
            top: 30,
            left: 16,
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.of(context).pop(); // Navigate back to the previous screen
              },
            ),
          ),
          // Main content
          SafeArea(
            child: Column(
              children: [
                SizedBox(height: 90), // Adjust space from top as needed

                // Header: COLOR PICKER
                buildHeader('COLOR PICKER'),

                SizedBox(height: 20), // Adjust space between header and color picker

                // Color picker widget
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      children: [
                        // Color picker area
                        ColorPicker(
                          pickerColor: _currentColor,
                          onColorChanged: (color) {
                            _updateColorInfo(color);
                          },
                          showLabel: false,
                          pickerAreaHeightPercent: 0.7,
                          enableAlpha: false, // Disable transparency
                          displayThumbColor: true,
                        ),
                      ],
                    ),
                  ),
                ),
                // Color Info Display
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildColorInfoRow("RGB", _rgbValue),
                      buildColorInfoRow("Hex", _hexValue),
                      buildColorInfoRow("CMYK", _cmykValue),
                      SizedBox(height: 20),
                      buildColorInfoRow("Color Combination", ""),
                      buildColorInfoRow("Complementary", _complementaryColor),
                      buildColorInfoRow("Analogous", _analogousColor),
                      buildColorInfoRow("Triadic", _triadicColor),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Header widget
  Widget buildHeader(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Color(0xFF3C3B3B),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ),
    );
  }

  // Color Info Display Rows
  Widget buildColorInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 5.0),
      child: Row(
        children: [
          Text(
            "$label: ",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

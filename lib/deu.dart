import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'deuHome.dart';
import 'colorLibrary.dart';

class DeuScreen extends StatelessWidget {
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background image filling the entire screen
          Positioned.fill(
            child: Image.asset(
              'lib/assets/ano.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: Text('Background image not found',
                      style: TextStyle(color: Colors.white)),
                );
              },
            ),
          ),

          // Back button at the top left
          Positioned(
            top: 30,
            left: 16,
            child: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(context); // Navigate back to the previous screen
              },
            ),
          ),

          // Main content
          SafeArea(
            child: Column(
              children: [
                SizedBox(height: 150),
                // Title Container with "DEUTERANOPIA" text
                Container(
                  padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 20.0),
                  decoration: BoxDecoration(
                    color: Color(0xFF4D4B4B),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'DEUTERANOPIA',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 60),

                // Icon grid with labels
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      children: [
                        buildIconWithLabel(
                          context: context,
                          imagePath: 'lib/assets/Upload.png',
                          label: 'Upload Image',
                          onTap: () => _pickImageFromGallery(context),
                        ),
                        buildIconWithLabel(
                          context: context,
                          imagePath: 'lib/assets/detector.png',
                          label: 'Camera',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => DeuHomeScreen()),
                            );
                          },
                        ),
                        buildIconWithLabel(
                          context: context,
                          imagePath: 'lib/assets/color library.png',
                          label: 'Color Library',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ColorLibraryScreen()),
                            );
                          },
                        ),
                      ],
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

  Widget buildIconWithLabel({
    required BuildContext context,
    required String imagePath,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xFF232325),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.broken_image,
                      size: 100,
                      color: Colors.grey,
                    );
                  },
                ),
              ),
            ),
          ),
          SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(color: Colors.white, fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Future<void> _pickImageFromGallery(BuildContext context) async {
    final XFile? pickedImage = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedImage != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DeuHomeScreen(uploadedImage: File(pickedImage.path)),
        ),
      );
    }
  }
}

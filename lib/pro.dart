import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // Import the ImagePicker
import 'dart:io'; // To handle File
import 'proHome.dart'; // Import the ProHomeScreen for navigation
import 'colorLibrary.dart'; // Import the ColorLibraryScreen

class ProScreen extends StatelessWidget {
  final ImagePicker _picker = ImagePicker(); // Instantiate the ImagePicker

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background image filling the entire screen
          Positioned.fill(
            child: Image.asset(
              'lib/assets/ano.png', // Background image path (ano.png)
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
                SizedBox(height: 150), // Adjusted space at the top to move the content down
                // Title Container with "PROTANOPIA" text
                Container(
                  padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 20.0),
                  decoration: BoxDecoration(
                    color: Color(0xFF4D4B4B),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'PROTANOPIA',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 60), // Additional space between title and icons

                // Icon grid with labels
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0), // Adjusted padding for alignment
                    child: GridView.count(
                      crossAxisCount: 2, // 2 icons per row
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
                              MaterialPageRoute(builder: (context) => ProHomeScreen()), // Navigate to ProHomeScreen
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
                              MaterialPageRoute(builder: (context) => ColorLibraryScreen()), // Navigate to ColorLibraryScreen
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

  // Helper method to build icon tiles with labels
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
                padding: const EdgeInsets.all(20.0), // Adjust padding for icon inside the container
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
          SizedBox(height: 8), // Space between icon and label
          Text(
            label,
            style: TextStyle(color: Colors.white, fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // Method to pick an image from the gallery and navigate to ProHomeScreen with the image
  Future<void> _pickImageFromGallery(BuildContext context) async {
    final XFile? pickedImage = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedImage != null) {
      // If an image is selected, navigate to ProHomeScreen and pass the image file
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProHomeScreen(uploadedImage: File(pickedImage.path)),
        ),
      );
    }
  }
}

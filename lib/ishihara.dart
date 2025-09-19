import 'package:newchromasight/result.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Import for input formatters
import 'dart:math'; // Import for shuffling the list

class IshiharaTestScreen extends StatefulWidget {
  @override
  _IshiharaTestScreenState createState() => _IshiharaTestScreenState();
}

class _IshiharaTestScreenState extends State<IshiharaTestScreen> {
  // List of image paths and correct answers with categories
  final List<Map<String, dynamic>> _ishiharaTests = [
    {'image': 'lib/assets/deu1.png', 'answer': '1', 'category': 'deuteranopia'},
    {'image': 'lib/assets/deu4.png', 'answer': '4', 'category': 'deuteranopia'},
    {'image': 'lib/assets/deu5.png', 'answer': '5', 'category': 'deuteranopia'},
    {'image': 'lib/assets/deu8.png', 'answer': '8', 'category': 'deuteranopia'},
    {'image': 'lib/assets/deu9.png', 'answer': '9', 'category': 'deuteranopia'},
    {'image': 'lib/assets/pro2.png', 'answer': '2', 'category': 'protanopia'},
    {'image': 'lib/assets/pro4.png', 'answer': '4', 'category': 'protanopia'},
    {'image': 'lib/assets/pro5.png', 'answer': '5', 'category': 'protanopia'},
    {'image': 'lib/assets/pro6.png', 'answer': '6', 'category': 'protanopia'},
    {'image': 'lib/assets/pro7.png', 'answer': '7', 'category': 'protanopia'},
    {'image': 'lib/assets/tri1.png', 'answer': '1', 'category': 'tritanopia'},
    {'image': 'lib/assets/tri2.png', 'answer': '2', 'category': 'tritanopia'},
    {'image': 'lib/assets/tri3.png', 'answer': '3', 'category': 'tritanopia'},
    {'image': 'lib/assets/tri4.png', 'answer': '4', 'category': 'tritanopia'},
    {'image': 'lib/assets/tri5.png', 'answer': '5', 'category': 'tritanopia'},
  ];

  int _currentIndex = 0;
  int _score = 0;
  int _deuteranopiaScore = 0;
  int _protanopiaScore = 0;
  int _tritanopiaScore = 0;
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // Shuffle the test images when the test starts
    _ishiharaTests.shuffle(Random()); // Shuffle the list with a random seed

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showInstructionDialog(context);
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // Disable the back button
        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        resizeToAvoidBottomInset: true, // Allows the layout to adapt when the keyboard appears
        body: Stack(
          children: [
            // Background image
            Positioned.fill(
              child: Image.asset(
                'lib/assets/ano.png', // Path to your background image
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

            SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // ISHIHARA TEST text with background
                  Container(
                    margin: EdgeInsets.only(top: 65.0), // Adjusted top margin to move the text down
                    padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 20.0),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.8), // Dark background for title
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'ISHIHARA TEST',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  // Image section (Flexible, takes remaining space)
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20.0),
                      child: Image.asset(
                        _ishiharaTests[_currentIndex]['image'], // Display the current image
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

                  // Input section (Moved upwards)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      height: 50, // Fixed height for input box
                      child: TextField(
                        controller: _textController, // Connect the text controller
                        style: TextStyle(color: Colors.white),
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        maxLength: 1, // Limit input to 1 character
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly, // Allow only numbers
                        ],
                        decoration: InputDecoration(
                          hintText: 'Type your answer',
                          counterText: '', // Hide the character counter
                          hintStyle: TextStyle(color: Colors.grey),
                          filled: true,
                          fillColor: Colors.black.withOpacity(0.7),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 15), // Reduced gap

                  // Next/Finish button (Moved upwards)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      width: double.infinity, // Button takes full width
                      child: ElevatedButton(
                        onPressed: _currentIndex < _ishiharaTests.length - 1
                            ? _nextImage // Navigate to the next image
                            : _finishTest, // Complete the test
                        child: Text(
                          _currentIndex < _ishiharaTests.length - 1 ? 'Next' : 'Finish',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.black, backgroundColor: Colors.white.withOpacity(0.9), // Text color for the button
                          padding: EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Show the instruction dialog when the screen loads
  void _showInstructionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.black.withOpacity(0.7),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Instructions',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  'Identify the number displayed in the image and type your answer in the field below.',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    'Okay',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.9),
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Go to the next image and check answer
  void _nextImage() {
    String userAnswer = _textController.text.trim(); // Trim any extra spaces

    if (userAnswer.isEmpty) {
      _showErrorDialog(context, "Please provide an answer before proceeding.");
      return;
    }

    // Only check if the user input is correct
    if (userAnswer == _ishiharaTests[_currentIndex]['answer']) {
      _score++; // Increment total score

      // Update specific category score
      if (_ishiharaTests[_currentIndex]['category'] == 'deuteranopia') {
        _deuteranopiaScore++;
      } else if (_ishiharaTests[_currentIndex]['category'] == 'protanopia') {
        _protanopiaScore++;
      } else if (_ishiharaTests[_currentIndex]['category'] == 'tritanopia') {
        _tritanopiaScore++;
      }
    }

    setState(() {
      _currentIndex++;
      _textController.clear(); // Clear the text field for the next question
    });
  }

  void _finishTest() {
    String userAnswer = _textController.text.trim(); // Trim any extra spaces

    if (userAnswer.isEmpty) {
      // Show error dialog if no answer is provided
      _showErrorDialog(context, "Please provide an answer before finishing.");
      return;
    }

    // If the answer is provided and matches, update the score
    if (userAnswer == _ishiharaTests[_currentIndex]['answer']) {
      _score++; // Increment total score for the last item

      // Update specific category score
      if (_ishiharaTests[_currentIndex]['category'] == 'deuteranopia') {
        _deuteranopiaScore++;
      } else if (_ishiharaTests[_currentIndex]['category'] == 'protanopia') {
        _protanopiaScore++;
      } else if (_ishiharaTests[_currentIndex]['category'] == 'tritanopia') {
        _tritanopiaScore++;
      }
    }

    // Determine diagnosis and navigate to result screen
    String diagnosis = '';
    String description = '';

    if (_score == _ishiharaTests.length) {
      diagnosis = 'Perfect Vision';
      description = 'Congratulations! You have achieved a perfect score. You do not exhibit signs of color blindness.';
    } else {
      int maxScore = [_deuteranopiaScore, _protanopiaScore, _tritanopiaScore].reduce((a, b) => a > b ? a : b);
      int minScore = [_deuteranopiaScore, _protanopiaScore, _tritanopiaScore].reduce((a, b) => a < b ? a : b);

      bool allScoresEqual = (_deuteranopiaScore == _protanopiaScore && _deuteranopiaScore == _tritanopiaScore);
      bool twoScoresEqual = (_deuteranopiaScore == _protanopiaScore || _protanopiaScore == _tritanopiaScore || _deuteranopiaScore == _tritanopiaScore);

      if (allScoresEqual || (twoScoresEqual && (maxScore - minScore) < 2)) {
        diagnosis = 'Inconclusive Results';
        description = 'Your results indicate similar difficulties across multiple categories of color vision deficiency. We recommend consulting an optometrist for a more detailed examination.';
      } else {
        if (_protanopiaScore < _deuteranopiaScore && _protanopiaScore < _tritanopiaScore) {
          diagnosis = 'Protanopia (Red-Green Color Blindness)';
          description = 'Protanopia is a type of color blindness where the person cannot distinguish between certain shades of red and green.';
        } else if (_deuteranopiaScore < _protanopiaScore && _deuteranopiaScore < _tritanopiaScore) {
          diagnosis = 'Deuteranopia (Green-Red Color Blindness)';
          description = 'Deuteranopia is a type of color blindness where the person cannot distinguish between certain shades of green and red.';
        } else if (_tritanopiaScore < _deuteranopiaScore && _tritanopiaScore < _protanopiaScore) {
          diagnosis = 'Tritanopia (Blue-Yellow Color Blindness)';
          description = 'Tritanopia is a rare form of color blindness where the person cannot distinguish between blue and yellow hues.';
        }
      }
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          score: _score,
          totalQuestions: _ishiharaTests.length,
          diagnosis: diagnosis,
          description: description,
        ),
      ),
    );
  }

  // Show error dialog if no answer is provided
  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Error'),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }
}

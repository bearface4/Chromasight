import 'dart:async';
import 'dart:typed_data';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:gallery_saver/gallery_saver.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:path_provider/path_provider.dart';
import 'deu.dart'; // Update with your package name
import 'package:flutter/services.dart';
import 'deuHome.dart';

final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();

class TutorialScreen extends StatefulWidget {
  final File? uploadedImage;

  TutorialScreen({this.uploadedImage});

  @override
  _TutorialScreenState createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen>
    with WidgetsBindingObserver, RouteAware {
  CameraController? _cameraController;
  bool _isCameraInitialized = false;
  bool _isFlashOn = false;
  bool _isFlashDisabled = false;
  bool _wasFlashOnBeforeCorrection = false;
  bool _isFrontCamera = false;
  Color _liveDetectedColor = Colors.transparent;
  String _liveHexColor = "#FFFFFF";
  double? _liveHue;
  String _liveColorName = "Unknown";
  bool _isProcessing = false;
  int _frameCounter = 0;
  final int _frameSampleRate = 5;
  List<CameraDescription>? _cameras;
  XFile? _capturedImage;
  File? _selectedImage;
  bool _isPictureTaken = false;
  bool _isImageUploaded = false;

  Offset _crosshairPosition = Offset.zero;

  String _liveSelectedColorNamePack = "Common";
  String _liveSelectedCameraQuality = "Medium";
  String _liveSelectedColorSpace = "RGB";
  String _liveSelectedMode = "Crosshair";

  String _imageSelectedColorNamePack = "Common";
  String _imageSelectedColorSpace = "RGB";
  String _imageSelectedMode = "Crosshair";

  Color _imageDetectedColor = Colors.transparent;
  String _imageHexColor = "#FFFFFF";
  double? _imageHue;
  String _imageColorName = "Unknown";

  final Map<String, Map<String, double?>> _namedColorsLAB = {
    'Red': {'L': 53.2329, 'A': 80.1093, 'B': 67.2201, 'Hue': 0.0},
    'Green': {'L': 46.2288, 'A': -51.6990, 'B': 49.8975, 'Hue': 120.0},
    'Blue': {'L': 32.3026, 'A': 79.1967, 'B': -107.8637, 'Hue': 240.0},
    'Yellow': {'L': 97.1382, 'A': -21.5559, 'B': 94.4825, 'Hue': 60.0},
    'Cyan': {'L': 91.1165, 'A': -48.0796, 'B': -14.1381, 'Hue': 180.0},
    'Magenta': {'L': 60.3199, 'A': 98.2542, 'B': -60.8430, 'Hue': 300.0},
    'Black': {'L': 0.0, 'A': 0.0, 'B': 0.0, 'Hue': 0.0},
    'White': {'L': 100.0, 'A': 0.0053, 'B': -0.0104, 'Hue': 0.0},
    'Gray': {'L': 53.5850, 'A': 0.0, 'B': 0.0, 'Hue': 0.0},
    'Orange': {'L': 74.9352, 'A': 23.9361, 'B': 78.9569, 'Hue': 30.0},
    'Pink': {'L': 81.0457, 'A': 20.0942, 'B': -4.9057, 'Hue': 330.0},
    'Purple': {'L': 29.7828, 'A': 58.9402, 'B': -36.4980, 'Hue': 270.0},
    'Brown': {'L': 37.9856, 'A': 13.5555, 'B': 34.6967, 'Hue': 30.0},
    // Add more colors if needed
  };

  final GlobalKey _cameraPreviewKey = GlobalKey();
  Size _cameraPreviewSize = Size.zero;
  ui.Image? _decodedImage;
  ByteData? _imageByteData;
  bool _isTritanopiaCorrectionEnabled = false;
  bool _showTritanopiaText = false;
  final GlobalKey _uploadedImageKey = GlobalKey();

  bool _isCapturedImageMode = false;
  File? _capturedImageFile;
  ui.Image? _capturedDecodedImage;
  ByteData? _capturedImageByteData;
  Offset _capturedCrosshairPosition = Offset.zero;
  Color _capturedDetectedColor = Colors.transparent;
  String _capturedHexColor = "#FFFFFF";
  double? _capturedHue;
  String _capturedColorName = "Unknown";
  String _capturedSelectedColorNamePack = "Common";
  String _capturedSelectedColorSpace = "RGB";
  String _capturedSelectedMode = "Crosshair";
  final GlobalKey _capturedImageKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (widget.uploadedImage != null) {
      setState(() {
        _selectedImage = widget.uploadedImage;
        _isImageUploaded = true;
        _isCameraInitialized = false;
      });
      _loadImageAndByteData();
    } else {
      _initializeCamera();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
    if (!_isImageUploaded && !_isCameraInitialized) {
      _initializeCamera();
    }
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    WidgetsBinding.instance.removeObserver(this);
    _disposeCamera();
    super.dispose();
  }

  Future<void> _disposeCamera() async {
    if (_cameraController != null) {
      await _cameraController!.dispose();
      _cameraController = null;
    }
    setState(() {
      _isCameraInitialized = false;
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_isImageUploaded) {
      if (state == AppLifecycleState.resumed) {
        if (!_isCameraInitialized) {
          _initializeCamera();
        }
      } else if (state == AppLifecycleState.paused ||
          state == AppLifecycleState.inactive) {
        _disposeCamera();
      }
    }
  }

  @override
  void didPopNext() {
    if (!_isCameraInitialized && !_isImageUploaded) {
      _initializeCamera();
    }
  }

  @override
  void didPushNext() {
    _disposeCamera();
  }

  @override
  void didPush() {}

  @override
  void didPop() {
    _disposeCamera();
  }

  Future<void> _initializeCamera() async {
    await Permission.camera.request();
    if (await Permission.camera.isGranted) {
      _cameras = await availableCameras();
      CameraDescription selectedCamera =
          _isFrontCamera ? _cameras!.last : _cameras!.first;
      await _startCamera(selectedCamera);
    } else {
      print("Camera permission not granted");
    }
  }

  Future<void> _startCamera(CameraDescription cameraDescription) async {
    if (_cameraController != null) {
      await _cameraController!.dispose();
    }

    ResolutionPreset resolutionPreset = ResolutionPreset.medium;
    if (_liveSelectedCameraQuality == "Low") {
      resolutionPreset = ResolutionPreset.low;
    } else if (_liveSelectedCameraQuality == "High") {
      resolutionPreset = ResolutionPreset.high;
    }

    _cameraController = CameraController(
      cameraDescription,
      resolutionPreset,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.yuv420,
    );

    try {
      await _cameraController!.initialize();
      setState(() {
        _isCameraInitialized = true;
        _isImageUploaded = false;
      });
      if (!_isTritanopiaCorrectionEnabled) {
        _startImageStream();
      }
    } catch (e) {
      print('Error initializing camera: $e');
    }
  }

  Future<void> _captureImage() async {
    if (_cameraController != null && _cameraController!.value.isInitialized) {
      try {
        await _cameraController!
            .setFlashMode(_isFlashOn ? FlashMode.torch : FlashMode.off);

        XFile image = await _cameraController!.takePicture();

        if (_isTritanopiaCorrectionEnabled) {
          File filteredImage =
              await _applyTritanopiaFilterToImage(File(image.path));
          setState(() {
            _capturedImage = XFile(filteredImage.path);
            _capturedImageFile = filteredImage;
            _isPictureTaken = true;
            _isCapturedImageMode = true;
          });
        } else {
          setState(() {
            _capturedImage = image;
            _capturedImageFile = File(image.path);
            _isPictureTaken = true;
            _isCapturedImageMode = true;
          });
        }

        await _loadCapturedImageAndByteData();
        _detectColorFromCapturedImage();
      } catch (e) {
        print('Error capturing image: $e');
      }
    }
  }

  Future<File> _applyTritanopiaFilterToImage(File imageFile) async {
    Uint8List imageData = await imageFile.readAsBytes();
    ui.Codec codec = await ui.instantiateImageCodec(imageData);
    ui.FrameInfo frameInfo = await codec.getNextFrame();
    ui.Image image = frameInfo.image;

    ui.PictureRecorder recorder = ui.PictureRecorder();
    Canvas canvas = Canvas(recorder);
    Paint paint = Paint();
    paint.colorFilter = ColorFilter.matrix(_deuteranopiaCorrectionMatrix);

    canvas.drawImage(image, Offset.zero, paint);
    ui.Image filteredImage =
        await recorder.endRecording().toImage(image.width, image.height);

    ByteData? byteData =
        await filteredImage.toByteData(format: ui.ImageByteFormat.png);
    Uint8List pngBytes = byteData!.buffer.asUint8List();

    final tempDir = await getTemporaryDirectory();
    String filteredImagePath =
        '${tempDir.path}/filtered_image_${DateTime.now().millisecondsSinceEpoch}.png';
    File filteredImageFile = File(filteredImagePath);
    await filteredImageFile.writeAsBytes(pngBytes);

    return filteredImageFile;
  }

  Future<void> _saveImageToGallery() async {
    if (_capturedImage != null) {
      try {
        if (_isTritanopiaCorrectionEnabled) {
          File filteredImage =
              await _applyTritanopiaFilterToImage(_capturedImageFile!);
          await GallerySaver.saveImage(filteredImage.path);
        } else {
          await GallerySaver.saveImage(_capturedImage!.path);
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Image saved to gallery!')),
        );
      } catch (e) {
        print('Error saving image to gallery: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save image.')),
        );
      }
    }
  }

  void _discardImage() {
    if (_capturedImage != null) {
      File(_capturedImage!.path).delete();
    }
    setState(() {
      _capturedImage = null;
      _capturedImageFile = null;
      _isPictureTaken = false;
      _isCapturedImageMode = false;
      _isTritanopiaCorrectionEnabled = false;
    });
  }

  Future<void> _toggleFlash() async {
    if (_cameraController != null && _cameraController!.value.isInitialized) {
      try {
        if (_isFlashOn) {
          await _cameraController!.setFlashMode(FlashMode.off);
        } else {
          try {
            await _cameraController!.setFlashMode(FlashMode.torch);
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Flash is not available on this camera")),
            );
          }
        }
        setState(() {
          _isFlashOn = !_isFlashOn;
        });
      } catch (e) {
        print("Error toggling flash: $e");
      }
    }
  }

  Future<void> _switchCamera() async {
    if (_cameras != null && _cameras!.length > 1) {
      _isFrontCamera = !_isFrontCamera;
      CameraDescription selectedCamera =
          _isFrontCamera ? _cameras!.last : _cameras!.first;
      await _startCamera(selectedCamera);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("No front camera available")),
      );
    }
  }

  void _startImageStream() {
    if (_cameraController != null) {
      _cameraController!.startImageStream((CameraImage image) {
        _frameCounter++;
        if (_frameCounter % _frameSampleRate == 0 && !_isProcessing) {
          _isProcessing = true;
          _detectExactColorAtCrosshair(image).then((_) {
            _isProcessing = false;
          });
        }
      });
    }
  }

  Future<void> _detectExactColorAtCrosshair(CameraImage image) async {
    if (_isTritanopiaCorrectionEnabled) return;

    try {
      final int imageWidth = image.width;
      final int imageHeight = image.height;

      RenderBox? renderBox =
          _cameraPreviewKey.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox == null) {
        return;
      }
      final Size previewSize = renderBox.size;

      double scaleX = imageWidth / previewSize.width;
      double scaleY = imageHeight / previewSize.height;

      double offsetY = 0.0;

      if (_liveSelectedMode == "Point") {
        double iconSize = 50.0;
        offsetY = iconSize / 2;
      }

      double previewCenterX = previewSize.width / 2;
      double previewCenterY = previewSize.height / 2 - offsetY;

      int imageX = (previewCenterX * scaleX).toInt();
      int imageY = (previewCenterY * scaleY).toInt();

      imageX = imageX.clamp(0, imageWidth - 1);
      imageY = imageY.clamp(0, imageHeight - 1);

      List<Color> colors = [];

      for (int dx = -2; dx <= 2; dx++) {
        for (int dy = -2; dy <= 2; dy++) {
          int x = imageX + dx;
          int y = imageY + dy;

          if (x >= 0 && x < imageWidth && y >= 0 && y < imageHeight) {
            Color color = _convertYUV420toRGB(image, x, y);
            colors.add(color);
          }
        }
      }

      int totalR = 0, totalG = 0, totalB = 0;

      for (var color in colors) {
        totalR += color.red;
        totalG += color.green;
        totalB += color.blue;
      }

      int count = colors.length;

      Color avgColor = Color.fromARGB(
        255,
        (totalR / count).toInt(),
        (totalG / count).toInt(),
        (totalB / count).toInt(),
      );

      if (_calculateColorDistanceLAB(avgColor, _liveDetectedColor) > 1.0) {
        setState(() {
          _liveDetectedColor = avgColor;
          _liveHexColor =
              '#${_liveDetectedColor.value.toRadixString(16).padLeft(8, '0').substring(2)}'
                  .toUpperCase();
          _liveColorName = _findClosestColorNameLAB(avgColor);

          double? hue = _namedColorsLAB[_liveColorName]?['Hue'];
          if (hue != null) {
            _liveHue = hue;
          } else {
            _liveHue = HSVColor.fromColor(_liveDetectedColor).hue;
            if (_liveHue!.isNaN) _liveHue = 0.0;
          }
        });
      }
    } catch (e) {
      print("Error detecting exact color: $e");
    }
  }

  Color _convertYUV420toRGB(CameraImage image, int x, int y) {
    final int uvRowStride = image.planes[1].bytesPerRow;
    final int uvPixelStride = image.planes[1].bytesPerPixel!;

    final int yp = y * image.planes[0].bytesPerRow + x;
    final int uvIndex = (y ~/ 2) * uvRowStride + (x ~/ 2) * uvPixelStride;

    final int yValue = image.planes[0].bytes[yp];
    final int uValue = image.planes[1].bytes[uvIndex];
    final int vValue = image.planes[2].bytes[uvIndex];

    double r = yValue + 1.370705 * (vValue - 128);
    double g = yValue - 0.337633 * (uValue - 128) - 0.698001 * (vValue - 128);
    double b = yValue + 1.732446 * (uValue - 128);

    r = r.clamp(0, 255);
    g = g.clamp(0, 255);
    b = b.clamp(0, 255);

    return Color.fromARGB(255, r.toInt(), g.toInt(), b.toInt());
  }

  String _findClosestColorNameLAB(Color detectedColor) {
    Map<String, double> detectedLAB = _rgbToLab(detectedColor);

    double closestDistance = double.infinity;
    String closestColorName = "Unknown";

    for (var entry in _namedColorsLAB.entries) {
      Map<String, double> entryLAB = {
        'L': entry.value['L'] ?? 0.0,
        'A': entry.value['A'] ?? 0.0,
        'B': entry.value['B'] ?? 0.0,
      };

      double labDistance = _calculateCIEDE2000(detectedLAB, entryLAB);
      double hueDifference = _calculateHueDifference(
          HSVColor.fromColor(detectedColor).hue, entry.value['Hue']);

      double totalDistance = labDistance + hueDifference * 0.1;

      if (totalDistance < closestDistance) {
        closestDistance = totalDistance;
        closestColorName = entry.key;
      }
    }

    return closestColorName;
  }

  double _calculateHueDifference(double detectedHue, double? namedHue) {
    if (namedHue == null) return 0.0;
    double diff = (detectedHue - namedHue).abs();
    return diff > 180 ? 360 - diff : diff;
  }

  double _calculateColorDistanceLAB(Color color1, Color color2) {
    Map<String, double> lab1 = _rgbToLab(color1);
    Map<String, double> lab2 = _rgbToLab(color2);
    return _calculateCIEDE2000(lab1, lab2);
  }

  Map<String, double> _rgbToLab(Color color) {
    double r = color.red / 255.0;
    double g = color.green / 255.0;
    double b = color.blue / 255.0;

    r = r > 0.04045 ? pow((r + 0.055) / 1.055, 2.4).toDouble() : r / 12.92;
    g = g > 0.04045 ? pow((g + 0.055) / 1.055, 2.4).toDouble() : g / 12.92;
    b = b > 0.04045 ? pow((b + 0.055) / 1.055, 2.4).toDouble() : b / 12.92;

    double x = r * 0.4124 + g * 0.3576 + b * 0.1805;
    double y = r * 0.2126 + g * 0.7152 + b * 0.0722;
    double z = r * 0.0193 + g * 0.1192 + b * 0.9505;

    x /= 0.95047;
    y /= 1.0;
    z /= 1.08883;

    x = x > 0.008856 ? pow(x, 1 / 3).toDouble() : (7.787 * x) + 16 / 116;
    y = y > 0.008856 ? pow(y, 1 / 3).toDouble() : (7.787 * y) + 16 / 116;
    z = z > 0.008856 ? pow(z, 1 / 3).toDouble() : (7.787 * z) + 16 / 116;

    double l = (116 * y) - 16;
    double a = 500 * (x - y);
    double bVal = 200 * (y - z);

    return {'L': l, 'A': a, 'B': bVal};
  }

  double _calculateCIEDE2000(
      Map<String, double> lab1, Map<String, double> lab2) {
    double L1 = lab1['L']!;
    double a1 = lab1['A']!;
    double b1 = lab1['B']!;

    double L2 = lab2['L']!;
    double a2 = lab2['A']!;
    double b2 = lab2['B']!;

    double avgLp = (L1 + L2) / 2.0;
    double C1 = sqrt(a1 * a1 + b1 * b1);
    double C2 = sqrt(a2 * a2 + b2 * b2);
    double avgC = (C1 + C2) / 2.0;

    double G = 0.5 * (1 - sqrt(pow(avgC, 7) / (pow(avgC, 7) + pow(25.0, 7))));
    double a1p = a1 * (1 + G);
    double a2p = a2 * (1 + G);
    double C1p = sqrt(a1p * a1p + b1 * b1);
    double C2p = sqrt(a2p * a2p + b2 * b2);
    double avgCp = (C1p + C2p) / 2.0;

    double h1p = atan2(b1, a1p);
    h1p += h1p < 0 ? 2 * pi : 0;
    double h2p = atan2(b2, a2p);
    h2p += h2p < 0 ? 2 * pi : 0;

    double avgHp = (C1p == 0 || C2p == 0)
        ? h1p + h2p
        : ((h1p - h2p).abs() > pi)
            ? (h1p + h2p + 2 * pi) / 2
            : (h1p + h2p) / 2;

    double T = 1 -
        0.17 * cos(avgHp - pi / 6) +
        0.24 * cos(2 * avgHp) +
        0.32 * cos(3 * avgHp + pi / 30) -
        0.20 * cos(4 * avgHp - 63 * pi / 180);

    double deltaHp = (C1p == 0 || C2p == 0)
        ? 0
        : (h2p - h1p).abs() <= pi
            ? h2p - h1p
            : h2p <= h1p
                ? h2p - h1p + 2 * pi
                : h2p - h1p - 2 * pi;

    deltaHp = 2 * sqrt(C1p * C2p) * sin(deltaHp / 2);

    double deltaLp = L2 - L1;
    double deltaCp = C2p - C1p;

    double SL =
        1 + ((0.015 * pow(avgLp - 50, 2)) / sqrt(20 + pow(avgLp - 50, 2)));
    double SC = 1 + 0.045 * avgCp;
    double SH = 1 + 0.015 * avgCp * T;

    double deltaTheta = 30 * exp(-pow((avgHp * 180 / pi - 275) / 25, 2));
    double RC = 2 * sqrt(pow(avgCp, 7) / (pow(avgCp, 7) + pow(25.0, 7)));
    double RT = -RC * sin(2 * deltaTheta * pi / 180);

    double deltaE = sqrt(pow(deltaLp / SL, 2) +
        pow(deltaCp / SC, 2) +
        pow(deltaHp / SH, 2) +
        RT * (deltaCp / SC) * (deltaHp / SH));

    return deltaE;
  }

  void _openPreferences() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return PreferencesDialog(
          selectedColorNamePack: _isImageUploaded
              ? _imageSelectedColorNamePack
              : _isCapturedImageMode
                  ? _capturedSelectedColorNamePack
                  : _liveSelectedColorNamePack,
          selectedCameraQuality: _liveSelectedCameraQuality,
          selectedColorSpace: _isImageUploaded
              ? _imageSelectedColorSpace
              : _isCapturedImageMode
                  ? _capturedSelectedColorSpace
                  : _liveSelectedColorSpace,
          selectedMode: _isImageUploaded
              ? _imageSelectedMode
              : _isCapturedImageMode
                  ? _capturedSelectedMode
                  : _liveSelectedMode,
          isImageUploaded: _isImageUploaded || _isCapturedImageMode,
          onPreferenceChanged: (colorPack, quality, colorSpace, mode) {
            setState(() {
              if (_isImageUploaded) {
                _imageSelectedColorNamePack = colorPack;
                _imageSelectedColorSpace = colorSpace;
                _imageSelectedMode = mode;
              } else if (_isCapturedImageMode) {
                _capturedSelectedColorNamePack = colorPack;
                _capturedSelectedColorSpace = colorSpace;
                _capturedSelectedMode = mode;
              } else {
                _liveSelectedColorNamePack = colorPack;
                _liveSelectedCameraQuality = quality;
                _liveSelectedColorSpace = colorSpace;
                _liveSelectedMode = mode;
              }
            });
          },
        );
      },
    );
  }

  Future<void> _uploadPhoto() async {
    final ImagePicker _picker = ImagePicker();
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      await _disposeCamera();
      setState(() {
        _selectedImage = File(image.path);
        _isImageUploaded = true;
        _isCameraInitialized = false;
        _crosshairPosition = Offset.zero;
      });
      await _loadImageAndByteData();
      _detectColorFromUploadedImage();
    }
  }

  Future<void> _loadImageAndByteData() async {
    if (_selectedImage != null) {
      _decodedImage = await _loadImage(_selectedImage!);
      _imageByteData =
          await _decodedImage!.toByteData(format: ui.ImageByteFormat.rawRgba);
    }
  }

  Future<void> _loadCapturedImageAndByteData() async {
    if (_capturedImageFile != null) {
      _capturedDecodedImage = await _loadImage(_capturedImageFile!);
      _capturedImageByteData = await _capturedDecodedImage!
          .toByteData(format: ui.ImageByteFormat.rawRgba);
    }
  }

  Future<void> _detectColorFromUploadedImage() async {
    if (_decodedImage != null && _imageByteData != null) {
      final ui.Image image = _decodedImage!;
      final ByteData byteData = _imageByteData!;

      RenderBox? renderBox =
          _uploadedImageKey.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox == null) {
        return;
      }
      final Size widgetSize = renderBox.size;

      double scaleX = image.width / widgetSize.width;
      double scaleY = image.height / widgetSize.height;

      double iconSize = 50.0;
      double offsetY = 0.0;

      if (_imageSelectedMode == "Point") {
        offsetY = iconSize / 2;
      }

      double localX = _crosshairPosition.dx;
      double localY = _crosshairPosition.dy - offsetY;

      int imageX = (localX * scaleX).toInt();
      int imageY = (localY * scaleY).toInt();

      imageX = imageX.clamp(0, image.width - 1);
      imageY = imageY.clamp(0, image.height - 1);

      List<Color> colors = [];

      for (int dx = -2; dx <= 2; dx++) {
        for (int dy = -2; dy <= 2; dy++) {
          int x = imageX + dx;
          int y = imageY + dy;

          if (x >= 0 && x < image.width && y >= 0 && y < image.height) {
            Color color = _getPixelColor(byteData, image.width, x, y);
            colors.add(color);
          }
        }
      }

      int totalR = 0, totalG = 0, totalB = 0;

      for (var color in colors) {
        totalR += color.red;
        totalG += color.green;
        totalB += color.blue;
      }

      int count = colors.length;

      Color avgColor = Color.fromARGB(
        255,
        (totalR / count).toInt(),
        (totalG / count).toInt(),
        (totalB / count).toInt(),
      );

      if (_calculateColorDistanceLAB(avgColor, _imageDetectedColor) > 1.0) {
        setState(() {
          _imageDetectedColor = avgColor;
          _imageHexColor =
              '#${_imageDetectedColor.value.toRadixString(16).padLeft(8, '0').substring(2)}'
                  .toUpperCase();
          _imageColorName = _findClosestColorNameLAB(avgColor);

          double? hue = _namedColorsLAB[_imageColorName]?['Hue'];
          if (hue != null) {
            _imageHue = hue;
          } else {
            _imageHue = HSVColor.fromColor(_imageDetectedColor).hue;
            if (_imageHue!.isNaN) _imageHue = 0.0;
          }
        });
      }
    }
  }

  Future<void> _detectColorFromCapturedImage() async {
    if (_capturedDecodedImage != null && _capturedImageByteData != null) {
      if (_isTritanopiaCorrectionEnabled) return;

      final ui.Image image = _capturedDecodedImage!;
      final ByteData byteData = _capturedImageByteData!;

      RenderBox? renderBox =
          _capturedImageKey.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox == null) {
        return;
      }
      final Size widgetSize = renderBox.size;

      double scaleX = image.width / widgetSize.width;
      double scaleY = image.height / widgetSize.height;

      double iconSize = 50.0;
      double offsetY = 0.0;

      if (_capturedSelectedMode == "Point") {
        offsetY = iconSize / 2;
      }

      double localX = _capturedCrosshairPosition.dx;
      double localY = _capturedCrosshairPosition.dy - offsetY;

      int imageX = (localX * scaleX).toInt();
      int imageY = (localY * scaleY).toInt();

      imageX = imageX.clamp(0, image.width - 1);
      imageY = imageY.clamp(0, image.height - 1);

      List<Color> colors = [];

      for (int dx = -2; dx <= 2; dx++) {
        for (int dy = -2; dy <= 2; dy++) {
          int x = imageX + dx;
          int y = imageY + dy;

          if (x >= 0 && x < image.width && y >= 0 && y < image.height) {
            Color color = _getPixelColor(byteData, image.width, x, y);
            colors.add(color);
          }
        }
      }

      int totalR = 0, totalG = 0, totalB = 0;

      for (var color in colors) {
        totalR += color.red;
        totalG += color.green;
        totalB += color.blue;
      }

      int count = colors.length;

      Color avgColor = Color.fromARGB(
        255,
        (totalR / count).toInt(),
        (totalG / count).toInt(),
        (totalB / count).toInt(),
      );

      if (_calculateColorDistanceLAB(avgColor, _capturedDetectedColor) > 1.0) {
        setState(() {
          _capturedDetectedColor = avgColor;
          _capturedHexColor =
              '#${_capturedDetectedColor.value.toRadixString(16).padLeft(8, '0').substring(2)}'
                  .toUpperCase();
          _capturedColorName = _findClosestColorNameLAB(avgColor);

          double? hue = _namedColorsLAB[_capturedColorName]?['Hue'];
          if (hue != null) {
            _capturedHue = hue;
          } else {
            _capturedHue = HSVColor.fromColor(_capturedDetectedColor).hue;
            if (_capturedHue!.isNaN) _capturedHue = 0.0;
          }
        });
      }
    }
  }

  Future<ui.Image> _loadImage(File file) async {
    final bytes = await file.readAsBytes();
    return await decodeImageFromList(bytes);
  }

  Color _getPixelColor(ByteData byteData, int imageWidth, int x, int y) {
    final int offset = (y * imageWidth + x) * 4;
    final int r = byteData.getUint8(offset);
    final int g = byteData.getUint8(offset + 1);
    final int b = byteData.getUint8(offset + 2);
    final int a = byteData.getUint8(offset + 3);
    return Color.fromARGB(a, r, g, b);
  }

  void _updateCrosshairPosition(DragUpdateDetails details) {
    setState(() {
      _crosshairPosition = details.localPosition;
      _detectColorFromUploadedImage();
    });
  }

  void _updateCapturedCrosshairPosition(DragUpdateDetails details) {
    setState(() {
      _capturedCrosshairPosition = details.localPosition;
      _detectColorFromCapturedImage();
    });
  }

  void _goBackToLiveFeed() async {
    setState(() {
      _isImageUploaded = false;
      _decodedImage = null;
      _imageByteData = null;
    });
    await _initializeCamera();
  }

  void _toggleTritanopiaCorrection() {
    setState(() {
      _isTritanopiaCorrectionEnabled = !_isTritanopiaCorrectionEnabled;
      if (_isTritanopiaCorrectionEnabled) {
        if (_cameraController != null) {
          _cameraController!.stopImageStream();
        }
        _wasFlashOnBeforeCorrection = _isFlashOn;
        if (_isFlashOn) {
          _toggleFlash();
        }
        _isFlashDisabled = true;
        _showTritanopiaText = true;
        Future.delayed(Duration(seconds: 5), () {
          setState(() {
            _showTritanopiaText = false;
          });
        });
      } else {
        if (_cameraController != null && !_isImageUploaded) {
          _startImageStream();
        }
        _isFlashDisabled = false;
        if (_wasFlashOnBeforeCorrection) {
          _toggleFlash();
        }
        _showTritanopiaText = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final double cameraHeight = MediaQuery.of(context).size.height * 0.55;

    final List<Color> hueColors = List.generate(361, (index) {
      return HSVColor.fromAHSV(1.0, index.toDouble(), 1.0, 1.0).toColor();
    });

    final List<double> hueStops = List.generate(361, (index) {
      return index.toDouble() / 360.0;
    });

    double barWidth = MediaQuery.of(context).size.width - 40;
    double lineWidth = 2.0;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'lib/assets/ano.png',
              fit: BoxFit.cover,
            ),
          ),
          if (_isCameraInitialized && !_isPictureTaken && !_isImageUploaded)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: cameraHeight,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned.fill(
                    child: Container(
                      key: _cameraPreviewKey,
                      child: _isTritanopiaCorrectionEnabled
                          ? ColorFiltered(
                              colorFilter: ColorFilter.matrix(
                                  _deuteranopiaCorrectionMatrix),
                              child: CameraPreview(_cameraController!),
                            )
                          : CameraPreview(_cameraController!),
                    ),
                  ),
                  if (!_isTritanopiaCorrectionEnabled)
                    _buildCrosshair(_liveSelectedMode),
                  // Conditionally render the "Point anywhere" text
                  if (!_isTritanopiaCorrectionEnabled)
                    Positioned(
                      top: cameraHeight * 0.7,
                      child: Container(
                        color: Colors.black.withOpacity(0.5),
                        padding:
                            EdgeInsets.symmetric(vertical: 8, horizontal: 20),
                        child: Text(
                          "Point anywhere to identify the color",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          // Color bar or tritanopia message
          if (!_isImageUploaded && !_isPictureTaken)
            Positioned(
              top: cameraHeight + 10,
              left: 20,
              right: 20,
              child: _isTritanopiaCorrectionEnabled
                  ? Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        "Correcting for green deficiency (Deuteranopia)",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    )
                  : Column(
                      children: [
                        Stack(
                          children: [
                            Container(
                              height: 30,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: hueColors,
                                  stops: hueStops,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            if (_liveHue != null)
                              Positioned(
                                left: (_liveHue! / 360.0) * barWidth -
                                    (lineWidth / 2),
                                top: 0,
                                bottom: 0,
                                child: Container(
                                  width: lineWidth,
                                  height: 30,
                                  color: Colors.white,
                                ),
                              ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Container(
                          padding:
                              EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                          decoration: BoxDecoration(
                            color: Color(0xFF232325),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            children: [
                              Text(
                                _liveColorName,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    _liveHexColor,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  IconButton(
                                    icon: Icon(
                                      Icons.copy,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                    onPressed: () {
                                      Clipboard.setData(
                                          ClipboardData(text: _liveHexColor));
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                            content:
                                                Text('Copied to clipboard')),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
            ),
          if (_isPictureTaken && _capturedImage != null && _isCapturedImageMode)
            Positioned(
              top: 80,
              left: 0,
              right: 0,
              child: GestureDetector(
                onPanUpdate: !_isTritanopiaCorrectionEnabled
                    ? _updateCapturedCrosshairPosition
                    : null,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final maxHeight = MediaQuery.of(context).size.height * 0.50;
                    return Stack(
                      children: [
                        Container(
                          key: _capturedImageKey,
                          child: _isTritanopiaCorrectionEnabled
                              ? ColorFiltered(
                                  colorFilter: ColorFilter.matrix(
                                      _deuteranopiaCorrectionMatrix),
                                  child: Image.file(
                                    _capturedImageFile!,
                                    width: double.infinity,
                                    height: maxHeight,
                                    fit: BoxFit.contain,
                                  ),
                                )
                              : Image.file(
                                  _capturedImageFile!,
                                  width: double.infinity,
                                  height: maxHeight,
                                  fit: BoxFit.contain,
                                ),
                        ),
                        if (!_isTritanopiaCorrectionEnabled)
                          Positioned(
                            left: _capturedCrosshairPosition.dx - 25,
                            top: _capturedSelectedMode == "Point"
                                ? _capturedCrosshairPosition.dy - 50
                                : _capturedCrosshairPosition.dy - 25,
                            child: _buildCrosshair(_capturedSelectedMode),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          if (_isImageUploaded && _selectedImage != null)
            Positioned(
              top: 80,
              left: 0,
              right: 0,
              child: GestureDetector(
                onPanUpdate: _updateCrosshairPosition,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final maxHeight = MediaQuery.of(context).size.height * 0.50;
                    return Stack(
                      children: [
                        Container(
                          key: _uploadedImageKey,
                          child: Image.file(
                            _selectedImage!,
                            width: double.infinity,
                            height: maxHeight,
                            fit: BoxFit.contain,
                          ),
                        ),
                        Positioned(
                          left: _crosshairPosition.dx - 25,
                          top: _imageSelectedMode == "Point"
                              ? _crosshairPosition.dy - 50
                              : _crosshairPosition.dy - 25,
                          child: _buildCrosshair(_imageSelectedMode),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          if (_isPictureTaken && _capturedImage != null && _isCapturedImageMode)
            Positioned(
              top: MediaQuery.of(context).size.height * 0.60,
              left: 20,
              right: 20,
              child: _isTritanopiaCorrectionEnabled
                  ? Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        "Correcting for green deficiency (Deuteranopia)",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    )
                  : Column(
                      children: [
                        Stack(
                          children: [
                            Container(
                              height: 30,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: hueColors,
                                  stops: hueStops,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            if (_capturedHue != null)
                              Positioned(
                                left: (_capturedHue! / 360.0) * barWidth -
                                    (lineWidth / 2),
                                top: 0,
                                bottom: 0,
                                child: Container(
                                  width: lineWidth,
                                  height: 30,
                                  color: Colors.white,
                                ),
                              ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Container(
                          padding:
                              EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                          decoration: BoxDecoration(
                            color: Color(0xFF232325),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            children: [
                              Text(
                                _capturedColorName,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    _capturedHexColor,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  IconButton(
                                    icon: Icon(
                                      Icons.copy,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                    onPressed: () {
                                      Clipboard.setData(ClipboardData(
                                          text: _capturedHexColor));
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                            content:
                                                Text('Copied to clipboard')),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
            ),
          if (_isImageUploaded)
            Positioned(
              top: MediaQuery.of(context).size.height * 0.60,
              left: 20,
              right: 20,
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        height: 30,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: hueColors,
                            stops: hueStops,
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      if (_imageHue != null)
                        Positioned(
                          left:
                              (_imageHue! / 360.0) * barWidth - (lineWidth / 2),
                          top: 0,
                          bottom: 0,
                          child: Container(
                            width: lineWidth,
                            height: 30,
                            color: Colors.white,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                    decoration: BoxDecoration(
                      color: Color(0xFF232325),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(
                          _imageColorName,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _imageHexColor,
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 10),
                            IconButton(
                              icon: Icon(
                                Icons.copy,
                                color: Colors.white,
                                size: 20,
                              ),
                              onPressed: () {
                                Clipboard.setData(
                                    ClipboardData(text: _imageHexColor));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text('Copied to clipboard')),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          if (!_isImageUploaded && !_isPictureTaken)
            Positioned(
              top: 40,
              left: 20,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Back Button
                  Column(
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DeuScreen(),
                            ),
                          );
                        },
                      ),
                      Text(
                        "Back",
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                  SizedBox(width: 58), // Add space between buttons

                  // Change Camera Button
                  Column(
                    children: [
                      IconButton(
                        icon: Icon(Icons.switch_camera, color: Colors.white),
                        onPressed: _switchCamera,
                      ),
                      Text(
                        "Switch Cam",
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                  SizedBox(width: 58), // Add space between buttons

                  // Tritanopia Correction Button (Filter)
                  Column(
                    children: [
                      IconButton(
                        icon: Icon(
                          Icons.remove_red_eye,
                          color: _isTritanopiaCorrectionEnabled
                              ? Colors.green
                              : Colors.white,
                        ),
                        onPressed: _toggleTritanopiaCorrection,
                      ),
                      Text(
                        "Filter",
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                  SizedBox(width: 47), // Add space between buttons

                  // Flash Toggle Button
                  Column(
                    children: [
                      IconButton(
                        icon: Icon(
                          _isFlashOn ? Icons.flash_on : Icons.flash_off,
                          color: _isFlashDisabled ? Colors.grey : Colors.white,
                        ),
                        onPressed: _isFlashDisabled ? null : _toggleFlash,
                      ),
                      Text(
                        "Flash",
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),

          // Buttons with texts in live feed
          if (!_isImageUploaded && !_isPictureTaken)
            Positioned(
              bottom: 50,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  // First row of buttons with texts
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: [
                          _buildStyledButton('Preferences', _openPreferences),
                          Text(
                            "Preferences",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          _buildStyledButton('Capture', _captureImage),
                          Text(
                            "Capture",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  // Second row of buttons with texts
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: [
                          _buildStyledButton('Upload Photo', _uploadPhoto),
                          Text(
                            "Upload",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          _buildStyledButton('Go back to Home', () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DeuScreen(),
                              ),
                            );
                          }),
                          Text(
                            "Go back to Home",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

          // Remove tutorial texts in capture mode
          if (_isPictureTaken && _isCapturedImageMode)
            Positioned(
              bottom: 50,
              left: 0,
              right: 0,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // First row with Preferences and Filter buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildStyledButton('Preferences', _openPreferences),
                      SizedBox(width: 10),
                      _buildStyledButton(
                        _isTritanopiaCorrectionEnabled
                            ? 'Off filter'
                            : 'On filter',
                        _toggleTritanopiaCorrection,
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  // Second row with Save to Gallery and Discard buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildStyledButton(
                          'Save to Gallery', _saveImageToGallery),
                      SizedBox(width: 10),
                      _buildStyledButton('Discard', _discardImage),
                    ],
                  ),
                ],
              ),
            ),
          if (_isImageUploaded)
            Positioned(
              bottom: 50,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStyledButton(
                          'Go back to live feed', _goBackToLiveFeed),
                      _buildStyledButton('Preferences', _openPreferences),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStyledButton(String label, VoidCallback onPressed) {
    return Container(
      width: 150,
      padding: EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Color(0xFF17191b),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.8),
            blurRadius: 20,
            spreadRadius: 1,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Center(
        child: TextButton(
          onPressed: onPressed,
          child: Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCrosshair(String mode) {
    switch (mode) {
      case "Crosshair":
        return _buildCrosshairDesign();
      case "Point":
        return _buildPointDesign();
      default:
        return _buildCrosshairDesign();
    }
  }

  Widget _buildCrosshairDesign() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 50, height: 2, color: Colors.white),
            SizedBox(width: 10), // Adjusted gap size
            Container(width: 50, height: 2, color: Colors.white),
          ],
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 2, height: 50, color: Colors.white),
            SizedBox(height: 10), // Adjusted gap size
            Container(width: 2, height: 50, color: Colors.white),
          ],
        ),
      ],
    );
  }

  Widget _buildPointDesign() {
    return Transform.translate(
      offset: Offset(0, -25),
      child: Icon(Icons.location_on, color: Colors.white, size: 50),
    );
  }

  // Improved Deuteranopia correction matrix using Daltonization technique
  final List<double> _deuteranopiaCorrectionMatrix = [
    1.0,
    0.0,
    0.0,
    0,
    0,
    0.0,
    1.0,
    0.0,
    0,
    0,
    -0.259,
    0.259,
    1.0,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
  ];
}

// PreferencesDialog Widget

class PreferencesDialog extends StatefulWidget {
  final String selectedColorNamePack;
  final String selectedCameraQuality;
  final String selectedColorSpace;
  final String selectedMode;
  final bool isImageUploaded;
  final Function(String, String, String, String) onPreferenceChanged;

  PreferencesDialog({
    required this.selectedColorNamePack,
    required this.selectedCameraQuality,
    required this.selectedColorSpace,
    required this.selectedMode,
    required this.isImageUploaded,
    required this.onPreferenceChanged,
  });

  @override
  _PreferencesDialogState createState() => _PreferencesDialogState();
}

class _PreferencesDialogState extends State<PreferencesDialog> {
  late String _colorNamePack;
  late String _cameraQuality;
  late String _colorSpace;
  late String _mode;

  @override
  void initState() {
    super.initState();
    _colorNamePack = widget.selectedColorNamePack;
    _cameraQuality = widget.selectedCameraQuality;
    _colorSpace = widget.selectedColorSpace;
    _mode = widget.selectedMode;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      backgroundColor: Colors.black,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          // Prevent overflow
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Preference",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),

              // Color Name Pack Preference
              _buildPreferenceRow(
                label: "Color Name Pack",
                value: _colorNamePack,
                items: ["Common", "Web-Safe"],
                onChanged: (value) {
                  setState(() {
                    _colorNamePack = value!;
                    widget.onPreferenceChanged(
                        _colorNamePack, _cameraQuality, _colorSpace, _mode);
                  });
                },
              ),
              SizedBox(height: 10),

              if (!widget.isImageUploaded)
                // Camera Quality only for live feed
                _buildPreferenceRow(
                  label: "Camera Quality",
                  value: _cameraQuality,
                  items: ["Low", "Medium", "High"],
                  onChanged: (value) {
                    setState(() {
                      _cameraQuality = value!;
                      widget.onPreferenceChanged(
                          _colorNamePack, _cameraQuality, _colorSpace, _mode);
                    });
                  },
                ),
              if (!widget.isImageUploaded) SizedBox(height: 10),

              // Color Space Preference
              _buildPreferenceRow(
                label: "Color Space",
                value: _colorSpace,
                items: ["RGB", "HEX", "CMYK"],
                onChanged: (value) {
                  setState(() {
                    _colorSpace = value!;
                    widget.onPreferenceChanged(
                        _colorNamePack, _cameraQuality, _colorSpace, _mode);
                  });
                },
              ),
              SizedBox(height: 20),

              // Mode Selection
              Text(
                "Mode",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildModeButton(
                    icon: Icons.add,
                    label: "Crosshair",
                    isSelected: _mode == "Crosshair",
                    onPressed: () {
                      setState(() {
                        _mode = "Crosshair";
                        widget.onPreferenceChanged(
                            _colorNamePack, _cameraQuality, _colorSpace, _mode);
                      });
                    },
                  ),
                  _buildModeButton(
                    icon: Icons.location_on,
                    label: "Point",
                    isSelected: _mode == "Point",
                    onPressed: () {
                      setState(() {
                        _mode = "Point";
                        widget.onPreferenceChanged(
                            _colorNamePack, _cameraQuality, _colorSpace, _mode);
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 20),

              // Close Button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  primary: Colors.grey[800],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  "Close",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPreferenceRow({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.grey[700],
            borderRadius: BorderRadius.circular(5),
          ),
          child: DropdownButton<String>(
            dropdownColor: Colors.grey[900],
            value: value,
            items: items
                .map(
                  (item) => DropdownMenuItem<String>(
                    value: item,
                    child: Text(
                      item,
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                )
                .toList(),
            onChanged: onChanged,
            underline: Container(),
          ),
        ),
      ],
    );
  }

  Widget _buildModeButton({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onPressed,
  }) {
    return Column(
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            primary: isSelected ? Colors.grey[700] : Colors.grey[900],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: onPressed,
          child: Icon(icon, color: Colors.white, size: 24),
        ),
        SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }
}

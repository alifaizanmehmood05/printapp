import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:path_provider/path_provider.dart';

class Editphotoscreen extends StatefulWidget {
  final File imageFile;
  const Editphotoscreen({super.key, required this.imageFile});

  @override
  State<Editphotoscreen> createState() => _EditphotoscreenState();
}

class _EditphotoscreenState extends State<Editphotoscreen> {
  final GlobalKey _imageKey = GlobalKey(); // ✅ For saving image
  double _brightness = 0.5;
  double _contrast = 0.5;
  double _saturation = 1.0;
  double _rotationAngle = 0.0;

  bool isSelected = false;
  bool brightness = false;
  bool contrast = false;
  bool saturation = false;

  bool _applyBrightness = false;
  bool _applyContrast = false;
  bool _applySaturation = false;

  File? _currentImage; // ✅ store cropped or updated image

  @override
  void initState() {
    super.initState();
    _currentImage = widget.imageFile; // start with original
  }

  // 🔹 Brightness Filter
  ColorFilter brightnessFilter() {
    final double shift = (_brightness - 0.5) * 255;
    return ColorFilter.matrix([
      1, 0, 0, 0, shift,
      0, 1, 0, 0, shift,
      0, 0, 1, 0, shift,
      0, 0, 0, 1, 0,
    ]);
  }

  // 🔹 Contrast Filter
  ColorFilter contrastFilter() {
    double c = _contrast * 2;
    double t = 128.0 * (1 - c);

    return ColorFilter.matrix([
      c, 0, 0, 0, t,
      0, c, 0, 0, t,
      0, 0, c, 0, t,
      0, 0, 0, 1, 0,
    ]);
  }

  // 🔹 Saturation Filter
  ColorFilter saturationFilter() {
    double s = _saturation;
    double invS = 1 - s;
    double r = 0.213 * invS;
    double g = 0.715 * invS;
    double b = 0.072 * invS;

    return ColorFilter.matrix([
      r + s, g,     b,     0, 0,
      r,     g + s, b,     0, 0,
      r,     g,     b + s, 0, 0,
      0,     0,     0,     1, 0,
    ]);
  }

  // 🔹 Magic Filter
  ColorFilter magicFilter() {
    return const ColorFilter.matrix([
      1.2, 0,   0,   0, 50,
      0,   1.2, 0,   0, 50,
      0,   0,   1.2, 0, 50,
      0,   0,   0,   1, 0,
    ]);
  }

  // 🔹 Save Edited Image as File
  Future<File?> _saveEditedImage() async {
    try {
      RenderRepaintBoundary boundary =
      _imageKey.currentContext!.findRenderObject() as RenderRepaintBoundary;

      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData =
      await image.toByteData(format: ui.ImageByteFormat.png);

      if (byteData != null) {
        final buffer = byteData.buffer;
        final directory = await getTemporaryDirectory();
        String filePath =
            "${directory.path}/edited_${DateTime.now().millisecondsSinceEpoch}.png";

        File file = File(filePath);
        await file.writeAsBytes(
          buffer.asUint8List(byteData.offsetInBytes, byteData.lengthInBytes),
        );
        return file;
      }
    } catch (e) {
      print("Error saving image: $e");
    }
    return null;
  }

  // 🔹 Crop Image
  Future<void> _cropImage() async {
    if (_currentImage == null) return;

    final CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: _currentImage!.path,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: Colors.deepPurple,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false,
        ),
        IOSUiSettings(title: 'Crop Image'),
      ],
    );

    if (croppedFile != null) {
      setState(() {
        _currentImage = File(croppedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          SizedBox.expand(
            child: Image.asset("assets/images/home.png", fit: BoxFit.cover),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 46),
                // 🔹 Top Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: const Text("Cancel",
                          style: TextStyle(
                              fontSize: 18,
                              color: Color(0xFF6B89E6),
                              fontWeight: FontWeight.bold)),
                    ),
                    const Text("Scan Editor",
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.black,
                            fontWeight: FontWeight.bold)),
                    InkWell(
                      onTap: () async {
                        File? editedFile = await _saveEditedImage();
                        if (editedFile != null) {
                          Navigator.pop(context, editedFile); // ✅ send back file
                        } else {
                          Navigator.pop(context);
                        }
                      },
                      child: const Text("Save",
                          style: TextStyle(
                              fontSize: 18,
                              color: Color(0xFF6B89E6),
                              fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // 🔹 Image Container
                Expanded(
                  child: Center(
                    child: Container(
                      height: 400,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 2,
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: RepaintBoundary(
                        key: _imageKey,
                        child: Transform.rotate(
                          angle: _rotationAngle,
                          child: ColorFiltered(
                            colorFilter: isSelected
                                ? magicFilter()
                                : (_applyBrightness
                                ? brightnessFilter()
                                : (_applyContrast
                                ? contrastFilter()
                                : (_applySaturation
                                ? saturationFilter()
                                : const ColorFilter.mode(
                              Colors.transparent,
                              BlendMode.multiply,
                            )))),
                            child: _currentImage != null
                                ? Image.file(_currentImage!, fit: BoxFit.contain)
                                : const SizedBox(),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // 🔹 Sliders
                if (brightness)
                  Slider(
                    value: _brightness,
                    min: 0.0,
                    max: 1.0,
                    onChanged: (v) =>
                        setState(() => {_brightness = v, _applyBrightness = true}),
                  ),
                if (contrast)
                  Slider(
                    value: _contrast,
                    min: 0.0,
                    max: 1.0,
                    onChanged: (v) =>
                        setState(() => {_contrast = v, _applyContrast = true}),
                  ),
                if (saturation)
                  Slider(
                    value: _saturation,
                    min: 0.0,
                    max: 2.0,
                    onChanged: (v) =>
                        setState(() => {_saturation = v, _applySaturation = true}),
                  ),

                const SizedBox(height: 20),

                // 🔹 Bottom Toolbar
                Container(
                  height: 64,
                  margin: const EdgeInsets.only(bottom: 30),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A000000),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _toolButton("Magic", "assets/images/magic.png", () {
                        setState(() {
                          isSelected = !isSelected;
                          brightness = contrast = saturation = false;
                        });
                      }),
                      _toolButton("Rotate", null, () {
                        setState(() {
                          _rotationAngle += 90 * 3.1415926535 / 180;
                          if (_rotationAngle >= 2 * 3.1415926535) {
                            _rotationAngle = 0.0;
                          }
                        });
                      }, icon: Icons.rotate_right),
                      _toolButton("Crop", "assets/images/crop.png", _cropImage),
                      _toolButton("Brightness", "assets/images/brightness.png",
                              () {
                            setState(() {
                              brightness = !brightness;
                              contrast = saturation = isSelected = false;
                            });
                          }),
                      _toolButton("Contrast", "assets/images/constrants.png",
                              () {
                            setState(() {
                              contrast = !contrast;
                              brightness = saturation = isSelected = false;
                              if (!contrast) _applyContrast = false;
                            });
                          }),
                      _toolButton("Saturation", "assets/images/saturation.png",
                              () {
                            setState(() {
                              saturation = !saturation;
                              brightness = contrast = isSelected = false;
                              if (!saturation) _applySaturation = false;
                            });
                          }),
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

  // 🔹 Reusable button widget
  Widget _toolButton(String label, String? asset, VoidCallback onTap,
      {IconData? icon}) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          asset != null
              ? Image.asset(asset, height: 30, width: 30)
              : Icon(icon, size: 30, color: const Color(0xFF6B89E6)),
          Text(label,
              style: const TextStyle(
                  fontSize: 8,
                  color: Color(0xFF6B89E6),
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

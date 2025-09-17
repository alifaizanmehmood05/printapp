import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:auto_size_text_field/auto_size_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';

final GlobalKey<_DrawingCanvasState> canvasKey = GlobalKey();
final GlobalKey repaintBoundaryKey = GlobalKey();
class DrawnPoint {
  final Offset offset;
  final Color color;
  final double strokeWidth;

  DrawnPoint({
    required this.offset,
    required this.color,
    required this.strokeWidth,
  });
}

class Drawscreen extends StatefulWidget {
  const Drawscreen({super.key});

  @override
  State<Drawscreen> createState() => _DrawscreenState();
}

class _DrawscreenState extends State<Drawscreen> {
  bool showtext = false;
  bool showcolor = false;

  int selectedTool = -1; // -1 = nothing selected

  // ✅ Each tool remembers its own color
  Map<int, Color> toolColors = {
    1: Colors.yellow,
    2: Colors.blue,
    3: Colors.green,
    4: Colors.black,
    5: Colors.white,
  };

  // ✅ Each tool remembers its own stroke
  Map<int, double> toolStrokes = {1: 10.0, 2: 5.0, 3: 1.0, 4: 2.0, 5: 15.0};

  // ✅ Add a variable to track the current text color
  Color currentTextColor = Colors.black;

  Color get selectedColor =>
      toolColors[selectedTool] ?? Colors.transparent; // default
  double get selectedStroke => toolStrokes[selectedTool] ?? 4.0; // default

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset("assets/images/home.png", fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 46),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Image.asset(
                        "assets/images/goback.png",
                        height: 50,
                        width: 50,
                      ),
                    ),
                    const SizedBox(width: 20),
                    const Expanded(
                      child: Center(
                        child: Text(
                          "Blank Canvas",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.black,
                            fontFamily: 'Ubanto',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        canvasKey.currentState?._shareCanvas();
                      },
                      child: Image.asset(
                        "assets/images/share.png",
                        height: 50,
                        width: 50,
                      ),
                    ),

                    const SizedBox(width: 10),
                    InkWell(
                      onTap: () {
                        canvasKey.currentState?.printCanvas(); // ✅ Print canvas

                      },
                      child: Image.asset(
                        "assets/images/printvector.png",
                        height: 50,
                        width: 50,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 44),
                Padding(
                  padding: const EdgeInsets.only(left: 0, right: 0),
                  child:
                  RepaintBoundary(
                    key: repaintBoundaryKey, // ✅ correct
                    child: DrawingCanvas(
                      key: canvasKey,
                      color: selectedColor,
                      strokeWidth: selectedStroke,
                      textColor: currentTextColor,
                    ),
                  ),

                ),

                const Spacer(),

                if (showcolor)
                  Padding(
                    padding: const EdgeInsets.only(left: 32),
                    child: Container(
                      height: 71,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: DecorationImage(
                          image: AssetImage(
                            "assets/images/backgroundforhandletext.png",
                          ),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceAround, // horizontal
                          crossAxisAlignment: CrossAxisAlignment
                              .center, // 👈 vertical centering
                          children: [
                            InkWell(
                              onTap: () {
                                canvasKey.currentState?.setFocusedTextAlign(TextAlign.left);
                              },
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Image.asset(
                                    "assets/images/alineshadow.png",
                                    height: 40,
                                    width: 40,
                                  ),
                                  Image.asset(
                                    "assets/images/left.png",
                                    height: 20,
                                    width: 20,
                                  ),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                canvasKey.currentState?.setFocusedTextAlign(TextAlign.center);
                              },
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Image.asset(
                                    "assets/images/alineshadow.png",
                                    height: 40,
                                    width: 40,
                                  ),
                                  Image.asset(
                                    "assets/images/alincenter.png",
                                    height: 20,
                                    width: 20,
                                  ),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                canvasKey.currentState?.setFocusedTextAlign(TextAlign.right);
                              },
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Image.asset(
                                    "assets/images/alineshadow.png",
                                    height: 40,
                                    width: 40,
                                  ),
                                  Image.asset(
                                    "assets/images/alinright.png",
                                    height: 20,
                                    width: 20,
                                  ),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                // ✅ Add a TextField dynamically
                                canvasKey.currentState?.addTextField();
                              },
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Image.asset(
                                    "assets/images/alineshadow.png",
                                    height: 40,
                                    width: 40,
                                  ),
                                  Image.asset(
                                    "assets/images/formatingtext.png",
                                    height: 20,
                                    width: 20,
                                  ),
                                ],
                              ),
                            ),

                            InkWell(
                              onTap: () async {
                                // ✅ Show color picker for text color
                                Color tempColor = currentTextColor;
                                await showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text("Pick a text color"),
                                      content: SingleChildScrollView(
                                        child: ColorPicker(
                                          pickerColor: tempColor,
                                          onColorChanged: (color) {
                                            tempColor = color;
                                          },
                                          showLabel: true,
                                          pickerAreaHeightPercent: 0.8,
                                        ),
                                      ),
                                      actions: [
                                        TextButton(
                                          child: const Text("Cancel"),
                                          onPressed: () => Navigator.pop(context),
                                        ),
                                        TextButton(
                                          child: const Text("Select"),
                                          onPressed: () {
                                            setState(() {
                                              currentTextColor = tempColor;
                                              // ✅ Update focused text field color
                                              canvasKey.currentState?.setFocusedTextColor(currentTextColor);
                                            });
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 0),
                                child: Image.asset(
                                  "assets/images/color.png",
                                  height: 40,
                                  width: 40,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                // 🔹 Color toolbar
                if (showtext)
                  Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: Container(
                      height: 71,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: const DecorationImage(
                          image: AssetImage(
                            "assets/images/newbackgroundforcolor.png",
                          ),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 7),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Pencil 1
                            InkWell(
                              onTap: () {
                                setState(() {
                                  selectedTool = 1;
                                });
                              },
                              child: Stack(
                                children: [
                                  Image.asset(
                                    "assets/images/highdensibackground.png",
                                    height: 40,
                                    width: 40,
                                    color: selectedTool == 1
                                        ? Colors.white38
                                        : Colors.white,
                                  ),
                                  Image.asset(
                                    "assets/images/yellowtipfinal.png",
                                    height: 40,
                                    width: 40,
                                    color: toolColors[1],
                                  ),
                                ],
                              ),
                            ),
                            // Pencil 2
                            InkWell(
                              onTap: () {
                                setState(() {
                                  selectedTool = 2;
                                });
                              },
                              child: Stack(
                                children: [
                                  Image.asset(
                                    "assets/images/markerbac.png",
                                    height: 40,
                                    width: 40,
                                    color: selectedTool == 2
                                        ? Colors.white38
                                        : Colors.white,
                                  ),
                                  Image.asset(
                                    "assets/images/markerfront.png",
                                    height: 40,
                                    width: 40,
                                    color: toolColors[2],
                                  ),
                                ],
                              ),
                            ),
                            // Pencil 3
                            InkWell(
                              onTap: () {
                                setState(() {
                                  selectedTool = 3;
                                });
                              },
                              child: Stack(
                                children: [
                                  Image.asset(
                                    "assets/images/backs.png",
                                    height: 40,
                                    width: 40,
                                    color: selectedTool == 3
                                        ? Colors.white38
                                        : Colors.white,
                                  ),
                                  Image.asset(
                                    "assets/images/front.png",
                                    height: 40,
                                    width: 40,
                                    color: toolColors[3],
                                  ),
                                ],
                              ),
                            ),
                            // Pencil 4
                            InkWell(
                              onTap: () {
                                setState(() {
                                  selectedTool = 4;
                                });
                              },
                              child: Stack(
                                children: [
                                  Image.asset(
                                    "assets/images/pencilbackgound.png",
                                    height: 40,
                                    width: 40,
                                    color: selectedTool == 4
                                        ? Colors.white38
                                        : Colors.white,
                                  ),
                                  Image.asset(
                                    "assets/images/tipandline.png",
                                    height: 40,
                                    width: 40,
                                    color: toolColors[4],
                                  ),
                                ],
                              ),
                            ),
                            // Eraser
                            InkWell(
                              onTap: () {
                                setState(() {
                                  selectedTool = 5;
                                });
                              },
                              child: Stack(
                                children: [
                                  Image.asset(
                                    "assets/images/clearbackground.png",
                                    height: 40,
                                    width: 40,
                                    color: selectedTool == 5
                                        ? Colors.white38
                                        : Colors.white,
                                  ),
                                  Image.asset(
                                    "assets/images/tipofclear.png",
                                    height: 40,
                                    width: 40,
                                  ),
                                ],
                              ),
                            ),
                            // 🎨 Color Picker
                            InkWell(
                              onTap: () async {
                                if (selectedTool == -1)
                                  return; // nothing selected

                                Color tempColor = toolColors[selectedTool]!;
                                await showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text("Pick a color"),
                                      content: SingleChildScrollView(
                                        child: ColorPicker(
                                          pickerColor: tempColor,
                                          onColorChanged: (color) {
                                            tempColor = color;
                                          },
                                          showLabel: true,
                                          pickerAreaHeightPercent: 0.8,
                                        ),
                                      ),
                                      actions: [
                                        TextButton(
                                          child: const Text("Cancel"),
                                          onPressed: () =>
                                              Navigator.pop(context),
                                        ),
                                        TextButton(
                                          child: const Text("Select"),
                                          onPressed: () {
                                            setState(() {
                                              toolColors[selectedTool] =
                                                  tempColor; // ✅ save for this tool
                                            });
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Image.asset(
                                  "assets/images/color.png",
                                  height: 40,
                                  width: 40,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                // 🔹 Bottom buttons
                Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: SizedBox(
                    height: 75,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Show color toolbar
                        InkWell(
                          onTap: () {
                            setState(() {
                              showcolor = !showcolor;
                              showtext = false;
                            });
                          },
                          child: Container(
                            height: 65,
                            width: 65,
                            decoration: BoxDecoration(
                              color: showcolor ? Colors.blue : Colors.white,
                              borderRadius: BorderRadius.circular(65),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 2,
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            alignment: Alignment.center,
                            child: Image.asset(
                              "assets/images/textimage.png",
                              height: 40,
                              width: 40,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        InkWell(
                          onTap: () async {
                            final ImagePicker picker = ImagePicker();
                            final XFile? pickedFile =
                            await picker.pickImage(source: ImageSource.gallery);

                            if (pickedFile != null) {
                              // ✂️ Crop the selected image
                              final CroppedFile? croppedFile = await ImageCropper().cropImage(
                                sourcePath: pickedFile.path,
                                aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1), // Square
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

                                final Uint8List imageBytes = await File(croppedFile.path).readAsBytes();


                                // ✅ Add image into DrawingCanvas
                                canvasKey.currentState?.addImage(imageBytes);
                              }
                            }
                          },
                          child: Container(
                            height: 65,
                            width: 65,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(65),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 2,
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            alignment: Alignment.center,
                            child: Image.asset(
                              "assets/images/galleryimage.png",
                              height: 40,
                              width: 40,
                            ),
                          ),
                        ),

                        const SizedBox(width: 20),
                        // Show pencil tools
                        InkWell(
                          onTap: () {
                            setState(() {
                              showtext = !showtext;
                              showcolor = false;
                            });
                          },
                          child: Container(
                            height: 65,
                            width: 65,
                            decoration: BoxDecoration(
                              color: showtext ? Colors.blue : Colors.white,
                              borderRadius: BorderRadius.circular(65),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 2,
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            alignment: Alignment.center,
                            child: Image.asset(
                              "assets/images/colorimage.png",
                              height: 40,
                              width: 40,
                            ),
                          ),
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
}

class DrawingCanvas extends StatefulWidget {
  final Color color;
  final double strokeWidth;
  final Color textColor; // ✅ Add textColor parameter

  const DrawingCanvas({
    super.key,
    this.color = Colors.black,
    this.strokeWidth = 4.0,
    this.textColor = Colors.black, // ✅ Default text color
  });

  @override
  _DrawingCanvasState createState() => _DrawingCanvasState();
}

class _DrawingCanvasState extends State<DrawingCanvas> {
  final List<DrawnPoint?> _points = [];

  // ✅ List of dynamic text fields
  final List<Map<String, dynamic>> _textFields = [];
  final List<Map<String, dynamic>> _images = [];

  Future<void> printCanvas() async {
    try {
      RenderRepaintBoundary boundary =
      repaintBoundaryKey.currentContext!.findRenderObject() as RenderRepaintBoundary;

      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();

      await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async {
          final pdf = pw.Document();

          final imagePdf = pw.MemoryImage(pngBytes);

          pdf.addPage(
            pw.Page(
              pageFormat: format,
              build: (context) {
                return pw.Center(
                  child: pw.Image(imagePdf),
                );
              },
            ),
          );

          return pdf.save();
        },
      );
    } catch (e) {
      print("Error printing canvas: $e");
    }
  }



  // In _DrawingCanvasState
  void setFocusedTextAlign(TextAlign align) {
    setState(() {
      final focusedField = _textFields.firstWhere(
            (tf) => tf['focusNode'].hasFocus,
        orElse: () => {},
      );
      if (focusedField != null) {
        focusedField['textAlign'] = align;
      }
    });
  }
  void addImage(Uint8List imageBytes) {
    setState(() {
      _images.add({
        'x': 80.0,
        'y': 80.0,
        'width': 150.0,
        'height': 150.0,
        'bytes': imageBytes,
        'selected': false,
      });
    });
  }


  void setFocusedTextColor(Color color) {
    setState(() {
      final focusedField = _textFields.firstWhere(
            (tf) => tf['focusNode'].hasFocus,
        orElse: () => {},
      );
      if (focusedField.isNotEmpty) {
        focusedField['color'] = color;
      }
    });
  }



  Future<void> _shareCanvas() async {
    try {
      RenderRepaintBoundary boundary =
      repaintBoundaryKey.currentContext!.findRenderObject()
      as RenderRepaintBoundary;

      ui.Image image = await boundary.toImage(pixelRatio: 3.0);

      ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();

      final tempDir = await getTemporaryDirectory();
      final file = await File('${tempDir.path}/canvas.png').create();
      await file.writeAsBytes(pngBytes);

      await Share.shareXFiles([XFile(file.path)], text: "Check out my canvas!");
    } catch (e) {
      print("Error sharing canvas: $e");
    }
  }



  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // --- Drawing Layer ---
        Container(
          height: 460,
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
          child: ClipRRect(

            borderRadius: BorderRadius.circular(16),
            child: GestureDetector(
              behavior: HitTestBehavior.translucent, // important to detect taps on empty areas
              onTap: () {
                // ✅ Unfocus all TextFields and hide keyboard
                FocusScope.of(context).unfocus();
                setState(() {}); // rebuild to hide delete icon
              },
              onPanUpdate: (details) {
                setState(() {
                  final renderBox = context.findRenderObject() as RenderBox;
                  final localPosition = renderBox.globalToLocal(details.globalPosition);

                  if (localPosition.dx >= 0 &&
                      localPosition.dy >= 0 &&
                      localPosition.dx <= renderBox.size.width &&
                      localPosition.dy <= renderBox.size.height) {
                    if (widget.color != Colors.transparent) {
                      _points.add(
                        DrawnPoint(
                          offset: localPosition,
                          color: widget.color,
                          strokeWidth: widget.strokeWidth,
                        ),
                      );
                    }
                  } else {
                    _points.add(null);
                  }
                });
              },
              onPanEnd: (_) => _points.add(null),
              child: CustomPaint(
                painter: _DrawingPainter(_points),
                size: Size.infinite,
              ),
            ),

          ),
        ),

        // --- TextFields Layer ---


        ..._images.map((img) {
          return Positioned(
            left: img['x'] as double,
            top: img['y'] as double,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  // If this image is already selected → unselect it
                  if (img['selected'] == true) {
                    img['selected'] = false;
                  } else {
                    // Deselect all other images first
                    for (var i in _images) {
                      i['selected'] = false;
                    }
                    // Select this one
                    img['selected'] = true;
                  }
                });
              },

              onPanUpdate: (details) {
                setState(() {
                  img['x'] = (img['x'] as double) + details.delta.dx;
                  img['y'] = (img['y'] as double) + details.delta.dy;
                });
              },
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Image.memory(
                    img['bytes'],
                    width: img['width'] as double,
                    height: img['height'] as double,
                    fit: BoxFit.cover,
                  ),

                  // ✅ Delete button
                  if (img['selected'] == true)
                    Positioned(
                      top: -10,
                      right: -10,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _images.remove(img);
                          });
                        },
                        child: Container(
                          height: 25,
                          width: 25,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.close, size: 16, color: Colors.white),
                        ),
                      ),
                    ),

                  // ✅ Resize handle
                  if (img['selected'] == true)
                    Positioned(
                      bottom: -10,
                      right: -10,
                      child: GestureDetector(
                        onPanUpdate: (details) {
                          setState(() {
                            img['width'] =
                                ((img['width'] as double) + details.delta.dx).clamp(50.0, 500.0);
                            img['height'] =
                                ((img['height'] as double) + details.delta.dy).clamp(50.0, 500.0);
                          });
                        },
                        child: Container(
                          height: 25,
                          width: 25,
                          decoration: const BoxDecoration(
                            color: Colors.blue,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.open_with, size: 12, color: Colors.white),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        }),





        ..._textFields.map((textField) {
          FocusNode focusNode = textField['focusNode'];
          return Positioned(
            left: textField['x'],
            top: textField['y'],
            child: GestureDetector(
              onPanUpdate: (details) {
                // Move text field
                setState(() {
                  textField['x'] += details.delta.dx;
                  textField['y'] += details.delta.dy;
                });
              },
              child: Stack(
                clipBehavior: Clip.none,
                children: [

                  // TextField with dynamic width and font size
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: textField['width'] ?? 120,
                      minWidth: 50,
                    ),
                    child: AutoSizeTextField(
                      controller: textField['controller'],
                      style: TextStyle(
                        fontSize: textField['fontSize'] ?? 20,
                        color: textField['color'] ?? widget.textColor, // ✅ Use widget.textColor as default
                      ),
                      textAlign: textField['textAlign'] ?? TextAlign.left, // ✅ apply alignment
                      keyboardType: TextInputType.multiline,
                      maxLines: null,
                      focusNode: focusNode,
                      decoration: InputDecoration(
                        hintText: "Edit me",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: BorderSide(
                            color: focusNode.hasFocus ? Colors.blue : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: BorderSide(color: Colors.transparent),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: BorderSide(color: Colors.blue, width: 2),
                        ),
                        contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      ),
                      onTap: () {
                        setState(() {}); // rebuild to show border when focused
                      },
                    ),
                  ),

                  // Delete button
                  if (focusNode.hasFocus)
                    Positioned(
                      top: -35,
                      right: -35,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _textFields.remove(textField);
                            focusNode.unfocus();
                          });
                        },
                        child: Container(
                          height: 50,
                          width: 50,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 30, right: 30),
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.red,
                              ),
                              child: Icon(Icons.close, size: 15, color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ),

                  // Resize handle (bottom-right)
                  if (focusNode.hasFocus)
                    Positioned(
                      bottom: -10,
                      right: -10,
                      child: GestureDetector(
                        onPanUpdate: (details) {
                          setState(() {
                            // Smooth resize factor based on drag distance
                            double scaleFactor = 0.1;
                            double newFontSize = (textField['fontSize'] ?? 20) + (details.delta.dx + details.delta.dy) * scaleFactor;
                            double newWidth = (textField['width'] ?? 120) + details.delta.dx;

                            // Clamp font size and width
                            if (newFontSize < 6) newFontSize = 6;
                            if (newFontSize > 50) newFontSize = 50;
                            if (newWidth < 50) newWidth = 50;
                            if (newWidth > 300) newWidth = 300;

                            textField['fontSize'] = newFontSize;
                            textField['width'] = newWidth;
                          });
                        },
                        child: Container(
                          height: 25,
                          width: 25,
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.open_with, size: 12, color: Colors.white),
                        ),
                      ),
                    ),

                ],
              ),
            ),
          );
        }),




      ],
    );
  }

  void addTextField() {
    setState(() {
      _textFields.add({
        'x': 50.0,
        'y': 50.0,
        'controller': TextEditingController(),
        'focusNode': FocusNode(), // ✅ new
        'textAlign': TextAlign.left, // default
        'color': widget.textColor, // ✅ Set initial color from widget
      });
    });
  }

}

class _DrawingPainter extends CustomPainter {
  final List<DrawnPoint?> points;

  _DrawingPainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    for (int i = 0; i < points.length - 1; i++) {
      if (points[i] != null && points[i + 1] != null) {
        final paint = Paint()
          ..color = points[i]!.color
          ..strokeCap = StrokeCap.round
          ..strokeWidth = points[i]!.strokeWidth;
        canvas.drawLine(points[i]!.offset, points[i + 1]!.offset, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DrawingPainter oldDelegate) => true;
}
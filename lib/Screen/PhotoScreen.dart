import 'dart:io';
import 'dart:typed_data'; // ✅ correct import for Uint8List
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;  // pdf widgets
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'editphotoscreen.dart';
class Photoscreen extends StatefulWidget {
  final File imageFile; // initial image

  const Photoscreen({super.key, required this.imageFile});

  @override
  State<Photoscreen> createState() => _PhotoscreenState();
}

class _PhotoscreenState extends State<Photoscreen> {
  late File _currentImage; // 👈 this holds the current/edited image



  @override
  void initState() {
    super.initState();
    _currentImage = widget.imageFile; // start with original image
  }

  void _shareImage() async {
    try {
      await Share.shareXFiles(
        [XFile(_currentImage.path)], // 👈 share current image
        text: "Here is my edited photo 📸", // optional caption
      );
    } catch (e) {
      debugPrint("Error sharing image: $e");
    }
  }

  // inside your widget where you handle the print tap
  void _printImage() async {
    debugPrint("📌 Print button clicked");
    try {
      final Uint8List bytes = await _currentImage.readAsBytes();
      debugPrint("✅ Image bytes loaded: ${bytes.length}");

      await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async {
          debugPrint("📄 Building PDF layout");
          final pw.Document doc = pw.Document();
          final pw.MemoryImage image = pw.MemoryImage(bytes);

          doc.addPage(
            pw.Page(
              pageFormat: format,
              build: (pw.Context ctx) {
                return pw.Center(
                  child: pw.Image(image, fit: pw.BoxFit.contain),
                );
              },
            ),
          );

          debugPrint("📤 Returning PDF bytes to Printing");
          return doc.save();
        },
      );
    } catch (e) {
      debugPrint("❌ Error printing image: $e");
    }
  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // background
          SizedBox.expand(
            child: Image.asset("assets/images/home.png", fit: BoxFit.cover),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 46),

                // Top bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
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
                          "Print photo",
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
                      onTap: _shareImage,
                      child: Image.asset(
                        "assets/images/share.png",
                        height: 50,
                        width: 50,
                      ),
                    ),
                    const SizedBox(width: 10),

                    // Edit button
                    InkWell(
                      onTap: () async {
                        // 👇 navigate to edit screen and wait for result
                        final File? editedImage = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Editphotoscreen(
                              imageFile: _currentImage,
                            ),
                          ),
                        );

                        // 👇 if user saved changes, update UI
                        if (editedImage != null) {
                          setState(() {
                            _currentImage = editedImage;
                          });
                        }
                      },
                      child: Image.asset(
                        "assets/images/edit.png",
                        height: 50,
                        width: 50,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 44),

                // Main image container
                Padding(
                  padding: const EdgeInsets.only(left: 30, right: 30),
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
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.file(
                        _currentImage, // 👈 always show latest image
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),

                const Spacer(),

                // Print button
                Padding(
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 16,
                    bottom: 30,
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      image: const DecorationImage(
                        image: AssetImage("assets/images/buttonbackground.png"),
                        fit: BoxFit.contain,
                      ),
                    ),

                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage("assets/images/buttonbackground.png"),
                            fit: BoxFit.contain,
                          ),
                        ),
                        child: InkWell(
                          onTap: () {
                            print("Print button tapped");
                            _printImage(); // 👈 call print function
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text(
                                "Print Photo",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontFamily: "UbantoMedium",
                                ),
                              ),
                              const SizedBox(width: 10),
                              Image.asset(
                                "assets/images/printphoto.png",
                                height: 27,
                                width: 30,
                              ),
                            ],
                          ),
                        ),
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

import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:printing/printing.dart';
import 'package:pdf/widgets.dart' as pw;

class Printwebsitescreen extends StatefulWidget {
  const Printwebsitescreen({super.key});

  @override
  State<Printwebsitescreen> createState() => _PrintwebsitescreenState();
}

class _PrintwebsitescreenState extends State<Printwebsitescreen> {
  late WebViewController _controller;
  final TextEditingController _textController = TextEditingController();
  final GlobalKey _webViewKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse("https://google.com"));
  }

  void _loadWebsite() {
    String input = _textController.text.trim();
    if (input.isEmpty) return;

    if (!input.startsWith("http")) {
      if (input.contains(".")) {
        input = "https://$input";
      } else {
        input = "https://www.google.com/search?q=$input";
      }
    }

    _controller.loadRequest(Uri.parse(input));
  }

  /// ✅ Capture WebView screenshot and print
  Future<void> _printScreenshot() async {
    try {
      RenderRepaintBoundary boundary = _webViewKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();

      final pdf = pw.Document();
      final pdfImage = pw.MemoryImage(pngBytes);

      pdf.addPage(
        pw.Page(
          build: (pw.Context context) {
            return pw.Center(child: pw.Image(pdfImage));
          },
        ),
      );

      await Printing.layoutPdf(
        onLayout: (format) async => pdf.save(),
      );
    } catch (e) {
      debugPrint("❌ Screenshot error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to capture WebView screenshot")),
      );
    }
  }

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
            padding: const EdgeInsets.only(left: 0, right: 0),
            child: Column(
              children: [
                const SizedBox(height: 46),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InkWell(
                        onTap: () => Navigator.pop(context),
                        child: Image.asset("assets/images/goback.png",
                            height: 50, width: 50),
                      ),
                      const SizedBox(width: 20),
                      const Expanded(
                        child: Center(
                          child: Text(
                            "Print Website",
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
                        onTap: _printScreenshot, // ✅ Print screenshot button
                        child: Image.asset("assets/images/printvector.png",
                            height: 50, width: 50),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xff1F767680),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _textController,
                            textAlignVertical: TextAlignVertical.center,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontFamily: 'Ubanto',
                              fontWeight: FontWeight.w400,
                            ),
                            decoration: const InputDecoration(
                              isCollapsed: true,
                              border: InputBorder.none,
                              hintText: "Search or type website URL",
                              hintStyle: TextStyle(
                                color: Color(0xff8E8E93),
                                fontSize: 14,
                                fontFamily: 'Ubanto',
                                fontWeight: FontWeight.w400,
                              ),
                              contentPadding:
                              EdgeInsets.symmetric(horizontal: 8),
                            ),
                            onSubmitted: (_) => _loadWebsite(),
                          ),
                        ),
                        InkWell(
                          onTap: _loadWebsite,
                          child: Image.asset("assets/images/refresh.png",
                              height: 24, width: 24, color: Colors.black),
                        ),
                        const SizedBox(width: 8),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: RepaintBoundary(
                    key: _webViewKey,
                    child: WebViewWidget(controller: _controller),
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

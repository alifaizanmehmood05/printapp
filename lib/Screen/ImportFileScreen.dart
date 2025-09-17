import 'package:printing/printing.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

class Importfilescreen extends StatefulWidget {
  final File file;
  const Importfilescreen({super.key, required this.file});

  @override
  State<Importfilescreen> createState() => _ImportfilescreenState();
}

class _ImportfilescreenState extends State<Importfilescreen> {
  PdfDocument? _pdfDocument;
  int _selectedPage = 1;

  final Map<int, Uint8List> _pageCache = {};
  final Map<int, Uint8List> _thumbCache = {};

  @override
  void initState() {
    super.initState();
    _initPdf();
  }

  Future<void> _initPdf() async {
    final doc = await PdfDocument.openFile(widget.file.path);
    setState(() {
      _pdfDocument = doc;
    });
  }

  /// ✅ Print the PDF
  Future<void> _printPdf() async {
    try {
      final bytes = await widget.file.readAsBytes();
      await Printing.layoutPdf(
        onLayout: (_) async => bytes,
      );
    } catch (e) {
      debugPrint("❌ Error printing PDF: $e");
    }
  }

  Future<Uint8List> _renderPage(int pageNumber) async {
    if (_pageCache.containsKey(pageNumber)) return _pageCache[pageNumber]!;
    final page = await _pdfDocument!.getPage(pageNumber);
    final pageImage = await page.render(
      width: page.width,
      height: page.height,
      backgroundColor: '#FFFFFF',
    );
    await page.close();
    _pageCache[pageNumber] = pageImage!.bytes;
    return pageImage.bytes;
  }

  Future<Uint8List> _renderThumb(int pageNumber) async {
    if (_thumbCache.containsKey(pageNumber)) return _thumbCache[pageNumber]!;
    final page = await _pdfDocument!.getPage(pageNumber);
    final pageImage = await page.render(
      width: 200,
      height: 300,
      backgroundColor: '#FFFFFF',
    );
    await page.close();
    _thumbCache[pageNumber] = pageImage!.bytes;
    return pageImage.bytes;
  }

  @override
  Widget build(BuildContext context) {
    if (_pdfDocument == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset("assets/images/home.png", fit: BoxFit.cover),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 46),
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
                          "Print Document",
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
                      onTap: _printPdf, // ✅ call print function
                      child: Image.asset(
                        "assets/images/printvector.png",
                        height: 50,
                        width: 50,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 44),

                // 👉 Selected Page Viewer
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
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
                      child: FutureBuilder<Uint8List>(
                        future: _renderPage(_selectedPage),
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            return Image.memory(snapshot.data!,
                                fit: BoxFit.contain);
                          }
                          return const Center(child: CircularProgressIndicator());
                        },
                      ),
                    ),
                  ),
                ),

                const Spacer(),

                // 👉 Thumbnails
                SizedBox(
                  height: 160,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _pdfDocument!.pagesCount,
                    itemBuilder: (context, index) {
                      final pageNumber = index + 1;
                      return GestureDetector(
                        onTap: () {
                          setState(() => _selectedPage = pageNumber);
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: 120,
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
                              child: FutureBuilder<Uint8List>(
                                future: _renderThumb(pageNumber),
                                builder: (context, snapshot) {
                                  if (snapshot.hasData) {
                                    return Image.memory(snapshot.data!,
                                        fit: BoxFit.cover);
                                  }
                                  return const Center(
                                      child: CircularProgressIndicator());
                                },
                              ),
                            ),
                          ),
                        ),
                      );
                    },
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

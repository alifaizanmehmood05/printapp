import 'dart:io';

import 'package:cunning_document_scanner/cunning_document_scanner.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Screen/PhotoScreen.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import 'DrawScreen.dart';
import 'ImportFileScreen.dart';
import 'PrintContactScreen.dart';
import 'PrintTextScreen.dart';
import 'PrintWebsiteScreen.dart';
import 'ScanFIleScreen.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  bool isChecked = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        backgroundColor: Color(0xFFB9C6EF),
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 50),
              Image.asset("assets/images/cross1.png", height: 50, width: 50),
              SizedBox(height: 20),

              Container(
                height: 45,
                decoration: BoxDecoration(
                  color: Color(0xFFB9C6EF),
                  // background color
                  borderRadius: BorderRadius.circular(12),
                  // optional rounded corners
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5), // shadow color
                      spreadRadius: 2, // how wide the shadow spreads
                      blurRadius: 8, // how soft the shadow is
                      offset: Offset(0, 3), // move shadow (x, y)
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    SizedBox(width: 16),
                    Image.asset(
                      "assets/images/staricon.png",
                      height: 30,
                      width: 30,
                    ),
                    Text(
                      "Premium Features",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontFamily: 'Ubanto',
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              Container(
                height: 45,
                decoration: BoxDecoration(
                  color: Color(0xFFB9C6EF),
                  // background color
                  borderRadius: BorderRadius.circular(12),
                  // optional rounded corners
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5), // shadow color
                      spreadRadius: 2, // how wide the shadow spreads
                      blurRadius: 8, // how soft the shadow is
                      offset: Offset(0, 3), // move shadow (x, y)
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    SizedBox(width: 16),
                    Image.asset(
                      "assets/images/privacypolicy.png",
                      height: 30,
                      width: 30,
                    ),
                    SizedBox(width: 10),
                    Text(
                      "Privacy Policy",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontFamily: 'Ubanto',
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              Container(
                height: 45,
                decoration: BoxDecoration(
                  color: Color(0xFFB9C6EF),
                  // background color
                  borderRadius: BorderRadius.circular(12),
                  // optional rounded corners
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5), // shadow color
                      spreadRadius: 2, // how wide the shadow spreads
                      blurRadius: 8, // how soft the shadow is
                      offset: Offset(0, 3), // move shadow (x, y)
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    SizedBox(width: 16),
                    Image.asset(
                      "assets/images/termsandconditions.png",
                      height: 30,
                      width: 30,
                    ),
                    SizedBox(width: 10),
                    Text(
                      "Terms & Conditions",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontFamily: 'Ubanto',
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                height: 45,
                decoration: BoxDecoration(
                  color: Color(0xFFB9C6EF),
                  // background color
                  borderRadius: BorderRadius.circular(12),
                  // optional rounded corners
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5), // shadow color
                      spreadRadius: 2, // how wide the shadow spreads
                      blurRadius: 8, // how soft the shadow is
                      offset: Offset(0, 3), // move shadow (x, y)
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    SizedBox(width: 16),
                    Image.asset(
                      "assets/images/rateus.png",
                      height: 30,
                      width: 30,
                    ),
                    SizedBox(width: 10),
                    Text(
                      "Rate Us",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontFamily: 'Ubanto',
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  height: 45,
                  decoration: BoxDecoration(
                    color: Color(0xFFB9C6EF),
                    // background color
                    borderRadius: BorderRadius.circular(12),
                    // optional rounded corners
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5), // shadow color
                        spreadRadius: 2, // how wide the shadow spreads
                        blurRadius: 8, // how soft the shadow is
                        offset: Offset(0, 3), // move shadow (x, y)
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 16),
                      Image.asset(
                        "assets/images/feedback.png",
                        height: 30,
                        width: 30,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Feedback",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontFamily: 'Ubanto',
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Stack(
        children: [
          // Background image
          SizedBox.expand(
            child: Image.asset("assets/images/home.png", fit: BoxFit.cover),
          ),

          // Foreground content (Column)
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 46),
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Builder(
                        builder: (context) => InkWell(
                          onTap: () {
                            Scaffold.of(context).openDrawer(); // 👈 Open drawer
                          },
                          child: Image.asset(
                            "assets/images/menu.png",
                            height: 50,
                            width: 50,
                          ),
                        ),
                      ),

                      Text(
                        "Smart Printer",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black,
                          fontFamily: 'Ubanto',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Material(
                        color: Colors.transparent,
                        // transparent background so only ripple shows
                        child: InkWell(
                          onTap: () {
                            // 👉 Open bottom sheet
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(25),
                                ),
                              ),
                              backgroundColor: Colors.white,
                              builder: (context) {
                                return Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Image.asset(
                                      "assets/images/newpremiumscreen.png",
                                      fit: BoxFit.cover,
                                    ),
                                    StatefulBuilder(
                                      builder: (context, setModalState) {
                                        return Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                Navigator.pop(context);
                                              },
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 16,
                                                  top: 30,
                                                ),
                                                child: Image.asset(
                                                  "assets/images/cross.png",
                                                  height: 50,
                                                  width: 50,
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 300),
                                            Center(
                                              child: Text(
                                                "Unlock Premium",
                                                style: TextStyle(
                                                  fontSize: 30,
                                                  color: Colors.white,
                                                  letterSpacing: 1.1,
                                                  fontFamily: 'UbantoBold',
                                                  fontWeight: FontWeight.bold,
                                                  height: 0.9,
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 20),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                left: 16,
                                              ),
                                              child: Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/images/primumbook.png",
                                                    height: 30,
                                                    width: 30,
                                                  ),
                                                  SizedBox(width: 10),
                                                  Text(
                                                    "Unlimited Printing Without Ads",
                                                    style: TextStyle(
                                                      fontSize: 18,
                                                      color: Colors.white,
                                                      letterSpacing: 1.1,
                                                      fontFamily: 'Ubanto',
                                                      fontWeight:
                                                          FontWeight.w200,
                                                      height: 0.9,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(height: 5),

                                            Padding(
                                              padding: const EdgeInsets.only(
                                                left: 16,
                                              ),
                                              child: Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/images/primumbook.png",
                                                    height: 30,
                                                    width: 30,
                                                  ),
                                                  SizedBox(width: 10),
                                                  Text(
                                                    "Unlock Type and print",
                                                    style: TextStyle(
                                                      fontSize: 18,
                                                      color: Colors.white,
                                                      letterSpacing: 1.1,
                                                      fontFamily: 'Ubanto',
                                                      fontWeight:
                                                          FontWeight.w200,
                                                      height: 0.9,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(height: 5),

                                            Padding(
                                              padding: const EdgeInsets.only(
                                                left: 16,
                                              ),
                                              child: Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/images/primumbook.png",
                                                    height: 30,
                                                    width: 30,
                                                  ),
                                                  SizedBox(width: 10),
                                                  Text(
                                                    "Unlock Draw and Print",
                                                    style: TextStyle(
                                                      fontSize: 18,
                                                      color: Colors.white,
                                                      letterSpacing: 1.1,
                                                      fontFamily: 'Ubanto',
                                                      fontWeight:
                                                          FontWeight.w200,
                                                      height: 0.9,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(height: 5),

                                            Padding(
                                              padding: const EdgeInsets.only(
                                                left: 16,
                                              ),
                                              child: Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/images/primumbook.png",
                                                    height: 30,
                                                    width: 30,
                                                  ),
                                                  SizedBox(width: 10),
                                                  Text(
                                                    "Print your Phone contacts ",
                                                    style: TextStyle(
                                                      fontSize: 18,
                                                      color: Colors.white,
                                                      letterSpacing: 1.1,
                                                      fontFamily: 'Ubanto',
                                                      fontWeight:
                                                          FontWeight.w200,
                                                      height: 0.9,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(height: 5),
                                            Container(
                                              margin: EdgeInsets.only(
                                                left: 16,
                                                right: 16,
                                                top: 20,
                                              ),
                                              height: 78,
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Colors.white,
                                                  width: 2,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(25),
                                              ),
                                              child: Stack(
                                                clipBehavior: Clip.none,
                                                // 🚀 allows children to overflow
                                                children: [
                                                  Positioned(
                                                    top: -10,
                                                    // now this won’t clip
                                                    right: 30,
                                                    child: Container(
                                                      height: 22,
                                                      width: 75,
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              12,
                                                            ),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          "Best Value",
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: TextStyle(
                                                            fontSize: 10,
                                                            color: Colors.black,
                                                            letterSpacing: 1.1,
                                                            fontFamily:
                                                                'Ubanto',
                                                            fontWeight:
                                                                FontWeight.w200,
                                                            height: 0.9,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets.only(
                                                              left: 16.0,
                                                            ),
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              "1 year, \$ 89.99",
                                                              style: TextStyle(
                                                                fontSize: 15,
                                                                color: Colors
                                                                    .white,
                                                                fontFamily:
                                                                    'Ubanto',
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                            Text(
                                                              "Only \$7.50/ month",
                                                              style: TextStyle(
                                                                fontSize: 12,
                                                                color: Colors
                                                                    .white,
                                                                fontFamily:
                                                                    'UbantoBold',
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w300,
                                                                height: 0.9,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets.only(
                                                              right: 16.0,
                                                            ),
                                                        child: InkWell(
                                                          onTap: () {
                                                            setModalState(() {
                                                              isChecked =
                                                                  !isChecked;
                                                            });
                                                          },
                                                          child: Container(
                                                            width: 20,
                                                            height: 20,
                                                            decoration: BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                              border: Border.all(
                                                                color: isChecked
                                                                    ? Colors
                                                                          .white
                                                                    : Colors
                                                                          .grey,
                                                                width: 2,
                                                              ),
                                                              color: isChecked
                                                                  ? Colors
                                                                        .transparent
                                                                  : Colors
                                                                        .transparent,
                                                            ),
                                                            child: isChecked
                                                                ? const Icon(
                                                                    Icons.check,
                                                                    color: Colors
                                                                        .white,
                                                                    size: 10,
                                                                  )
                                                                : null,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(height: 30),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                left: 32,
                                                right: 32,
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "1 month, \$14.99",
                                                    style: TextStyle(
                                                      fontSize: 15,
                                                      color: Color(
                                                        0xff33FFFFFF,
                                                      ),
                                                      letterSpacing: 1.1,
                                                      fontFamily: 'Ubanto',
                                                      fontWeight:
                                                          FontWeight.w200,
                                                      height: 0.9,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(),
                                                    child: InkWell(
                                                      onTap: () {
                                                        setModalState(() {
                                                          isChecked =
                                                              !isChecked;
                                                        });
                                                      },
                                                      child: Container(
                                                        width: 20,
                                                        height: 20,
                                                        decoration: BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                          border: Border.all(
                                                            color: isChecked
                                                                ? Colors.white
                                                                : Colors.grey,
                                                            width: 2,
                                                          ),
                                                          color: isChecked
                                                              ? Colors
                                                                    .transparent
                                                              : Colors
                                                                    .transparent,
                                                        ),
                                                        child: isChecked
                                                            ? const Icon(
                                                                Icons.check,
                                                                color: Colors
                                                                    .white,
                                                                size: 10,
                                                              )
                                                            : null,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            Stack(
                                              children: [
                                                Container(
                                                  margin: EdgeInsets.only(
                                                    left: 16,
                                                    right: 16,
                                                    top: 30,
                                                  ),
                                                  height: 50,
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    image: DecorationImage(
                                                      image: AssetImage(
                                                        "assets/images/buttonbackground.png",
                                                      ),
                                                      fit: BoxFit.cover,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          25,
                                                        ),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      "Continue",
                                                      style: TextStyle(
                                                        fontSize: 16,
                                                        color: Colors.white,
                                                        fontFamily: 'Ubanto',
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          borderRadius: BorderRadius.circular(13),
                          // circular ripple
                          child: Ink(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage("assets/images/premimum.png"),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          elevation: 4,
                          margin: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 20,
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Ink.image(
                            image: AssetImage("assets/images/gallerypick.png"),
                            fit: BoxFit.cover,
                            height: 160,
                            width: double.infinity,
                            child:
                             InkWell(
                              onTap: () async
                              {
                                final ImagePicker picker = ImagePicker();
                                final XFile? pickedFile = await picker
                                    .pickImage(source: ImageSource.gallery);

                                if (pickedFile != null) {
                                  // ✂️ Crop the selected image
                                  final CroppedFile? croppedFile =
                                      await ImageCropper().cropImage(
                                        sourcePath: pickedFile.path,
                                        aspectRatio: const CropAspectRatio(
                                          ratioX: 1,
                                          ratioY: 1,
                                        ), // Square
                                        uiSettings: [
                                          AndroidUiSettings(
                                            toolbarTitle: 'Crop Image',
                                            toolbarColor: Colors.deepPurple,
                                            toolbarWidgetColor: Colors.white,
                                            initAspectRatio:
                                                CropAspectRatioPreset.original,
                                            lockAspectRatio: false,
                                          ),
                                          IOSUiSettings(title: 'Crop Image'),
                                        ],
                                      );

                                  if (croppedFile != null) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Photoscreen(
                                          imageFile: File(
                                            croppedFile.path,
                                          ), // ✅ only once
                                        ),
                                      ),
                                    );
                                  }
                                }
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 18.0,
                                  top: 40.0,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "From\nPhotos",
                                      style: TextStyle(
                                        fontSize: 30,
                                        color: Colors.white,
                                        letterSpacing: 1.1,
                                        fontFamily: 'UbantoBold',
                                        fontWeight: FontWeight.bold,
                                        height: 0.9,
                                      ),
                                    ),
                                    Text(
                                      "Take a photo from Camera",
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.white.withOpacity(0.6),
                                        fontFamily: 'UbantoSemiBold',
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),),
                        ),

                        InkWell(
                          onTap: () async {
                            final ImagePicker picker = ImagePicker();

                            // 📸 Capture from camera
                            final XFile? pickedFile = await picker.pickImage(
                              source: ImageSource.camera,
                              preferredCameraDevice: CameraDevice.rear,
                            );

                            if (pickedFile != null) {
                              // ✂️ Crop the captured image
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
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Photoscreen(
                                      imageFile: File(croppedFile.path),
                                    ),
                                  ),
                                );
                              }
                            }
                          },
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                            elevation: 4,
                            margin: const EdgeInsets.symmetric(horizontal: 10),
                            child: Container(
                              height: 160,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                image: const DecorationImage(
                                  image: AssetImage("assets/images/base.png"),
                                  fit: BoxFit.cover,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(left: 18.0, top: 40.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Take\nPhotos",
                                      style: TextStyle(
                                        fontSize: 30,
                                        color: Colors.white,
                                        letterSpacing: 1.1,
                                        fontFamily: 'UbantoBold',
                                        fontWeight: FontWeight.bold,
                                        height: 0.9,
                                      ),
                                    ),
                                    Text(
                                      "Take a photo from Camera",
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.white.withOpacity(0.6),
                                        fontFamily: 'UbantoSemiBold',
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.only(left: 16),
                          child: Text(
                            "create and print",
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.black,
                              fontFamily: 'Ubanto',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [

                            // Inside your widget
                            InkWell(
                              onTap: () async {
                                // 📂 Pick only PDF files
                                FilePickerResult? result = await FilePicker.platform.pickFiles(
                                  type: FileType.custom,
                                  allowedExtensions: ['pdf'], // only allow pdf
                                );

                                if (result != null) {
                                  File file = File(result.files.single.path!);

                                  // 👉 Pass the file to the next screen
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Importfilescreen(file: file),
                                    ),
                                  );
                                } else {
                                  // User canceled picking
                                  debugPrint("No file selected");
                                }
                              },

                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                elevation: 4,
                                margin: const EdgeInsets.symmetric(horizontal: 10),
                                child: Container(
                                  height: 160,
                                  width: 160,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                    image: const DecorationImage(
                                      image: AssetImage("assets/images/file.png"),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 12.0, top: 20.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          "Import File",
                                          style: TextStyle(
                                            fontSize: 20,
                                            color: Colors.white,
                                            letterSpacing: 1.1,
                                            fontFamily: 'UbantoBold',
                                            fontWeight: FontWeight.bold,
                                            height: 0.9,
                                          ),
                                        ),
                                        Text(
                                          "Take a photo from Camera",
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Colors.white.withValues(alpha: 0.6),
                                            fontFamily: 'UbantoSemiBold',
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            InkWell(

                              onTap: () async {
                                try {
                                  // Start scanner
                                  List<String>? pictures = await CunningDocumentScanner.getPictures();

                                  if (pictures == null || pictures.isEmpty) {
                                    debugPrint("❌ No document scanned");
                                    return;
                                  }

                                  // ✅ Navigate to new screen with scanned docs
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Scanfilescreen(scannedPaths: pictures),
                                    ),
                                  );
                                } catch (e) {
                                  debugPrint("⚠️ Error scanning: $e");
                                }
                              },


                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    25,
                                  ), // cardCornerRadius
                                ),
                                elevation: 4, // app:cardElevation
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                child: Container(
                                  height: 160,
                                  width: 160,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                    image: DecorationImage(
                                      image: AssetImage(
                                        "assets/images/scan.png",
                                      ),
                                      // same as android:background
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                      left: 12.0,
                                      top: 20.0,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Scan File",
                                          style: TextStyle(
                                            fontSize: 20,
                                            // android:textSize="34dp"
                                            color: Colors.white,
                                            letterSpacing: 1.1,
                                            // android:letterSpacing="1.2dp"
                                            fontFamily: 'UbantoBold',
                                            // match your font
                                            fontWeight: FontWeight.bold,
                                            height: 0.9,
                                          ),
                                        ), // space between texts
                                        Text(
                                          "Take a photo from Camera",
                                          style: TextStyle(
                                            fontSize: 10,
                                            // android:textSize="10sp"
                                            color: Colors.white.withOpacity(
                                              0.6,
                                            ),
                                            // #99FFFFFF
                                            fontFamily: 'UbantoSemiBold',
                                            // match your font
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Printtextscreen(),
                                  ),
                                );
                              },
                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    25,
                                  ), // cardCornerRadius
                                ),
                                elevation: 4, // app:cardElevation
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                child: Container(
                                  height: 160,
                                  width: 160,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                    image: DecorationImage(
                                      image: AssetImage(
                                        "assets/images/printtext.png",
                                      ),
                                      // same as android:background
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                      left: 12.0,
                                      top: 20.0,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Print Text",
                                          style: TextStyle(
                                            fontSize: 20,
                                            // android:textSize="34dp"
                                            color: Colors.white,
                                            letterSpacing: 1.1,
                                            // android:letterSpacing="1.2dp"
                                            fontFamily: 'UbantoBold',
                                            // match your font
                                            fontWeight: FontWeight.bold,
                                            height: 0.9,
                                          ),
                                        ), // space between texts
                                        Text(
                                          "Write to print",
                                          style: TextStyle(
                                            fontSize: 10,
                                            // android:textSize="10sp"
                                            color: Colors.white.withOpacity(
                                              0.6,
                                            ),
                                            // #99FFFFFF
                                            fontFamily: 'UbantoSemiBold',
                                            // match your font
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Printwebsitescreen(),
                                  ),
                                );
                              },
                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    25,
                                  ), // cardCornerRadius
                                ),
                                elevation: 4, // app:cardElevation
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                child: Container(
                                  height: 160,
                                  width: 160,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                    image: DecorationImage(
                                      image: AssetImage(
                                        "assets/images/printwebsite.png",
                                      ),
                                      // same as android:background
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                      left: 12.0,
                                      top: 20.0,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Print Website",
                                          style: TextStyle(
                                            fontSize: 20,
                                            // android:textSize="34dp"
                                            color: Colors.white,
                                            letterSpacing: 1.1,
                                            // android:letterSpacing="1.2dp"
                                            fontFamily: 'UbantoBold',
                                            // match your font
                                            fontWeight: FontWeight.bold,
                                            height: 0.9,
                                          ),
                                        ), // space between texts
                                        Text(
                                          "Search and print",
                                          style: TextStyle(
                                            fontSize: 10,
                                            // android:textSize="10sp"
                                            color: Colors.white.withOpacity(
                                              0.6,
                                            ),
                                            // #99FFFFFF
                                            fontFamily: 'UbantoSemiBold',
                                            // match your font
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Printcontactscreen(),
                                  ),
                                );
                              },
                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    25,
                                  ), // cardCornerRadius
                                ),
                                elevation: 4, // app:cardElevation
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                child: Container(
                                  height: 160,
                                  width: 160,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                    image: DecorationImage(
                                      image: AssetImage(
                                        "assets/images/printcontect.png",
                                      ),
                                      // same as android:background
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                      left: 12.0,
                                      top: 20.0,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Print Contact",
                                          style: TextStyle(
                                            fontSize: 20,
                                            // android:textSize="34dp"
                                            color: Colors.white,
                                            letterSpacing: 1.1,
                                            // android:letterSpacing="1.2dp"
                                            fontFamily: 'UbantoBold',
                                            // match your font
                                            fontWeight: FontWeight.bold,
                                            height: 0.9,
                                          ),
                                        ), // space between texts
                                        Text(
                                          "Print your contacts",
                                          style: TextStyle(
                                            fontSize: 10,
                                            // android:textSize="10sp"
                                            color: Colors.white.withOpacity(
                                              0.6,
                                            ),
                                            // #99FFFFFF
                                            fontFamily: 'UbantoSemiBold',
                                            // match your font
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Drawscreen(),
                                  ),
                                );
                              },
                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    25,
                                  ), // cardCornerRadius
                                ),
                                elevation: 4, // app:cardElevation
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                child: Container(
                                  height: 160,
                                  width: 160,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                    image: DecorationImage(
                                      image: AssetImage(
                                        "assets/images/drawthings.png",
                                      ),
                                      // same as android:background
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                      left: 12.0,
                                      top: 20.0,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Draw Things",
                                          style: TextStyle(
                                            fontSize: 20,
                                            // android:textSize="34dp"
                                            color: Colors.white,
                                            letterSpacing: 1.1,
                                            // android:letterSpacing="1.2dp"
                                            fontFamily: 'UbantoBold',
                                            // match your font
                                            fontWeight: FontWeight.bold,
                                            height: 0.9,
                                          ),
                                        ), // space between texts
                                        Text(
                                          "Add your drawings",
                                          style: TextStyle(
                                            fontSize: 10,
                                            // android:textSize="10sp"
                                            color: Colors.white.withOpacity(
                                              0.6,
                                            ),
                                            // #99FFFFFF
                                            fontFamily: 'UbantoSemiBold',
                                            // match your font
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 100),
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

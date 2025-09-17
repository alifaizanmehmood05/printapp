import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Printcontactscreen extends StatefulWidget {
  @override
  _PrintcontactscreenState createState() => _PrintcontactscreenState();
}

class _PrintcontactscreenState extends State<Printcontactscreen> {
  List<Contact> _contacts = [];
  List<Contact> _filteredContacts = [];
  TextEditingController _searchController = TextEditingController();

  // ✅ Track selected contacts
  Set<String> _selectedContacts = {};

  @override
  void initState() {
    super.initState();
    _loadContacts();

    _searchController.addListener(() {
      filterContacts();
    });
  }

  Future<void> _loadContacts() async {
    var status = await Permission.contacts.request();

    if (status.isGranted) {
      List<Contact> contacts = await FlutterContacts.getContacts(
        withProperties: true,
        withPhoto: true,
      );

      setState(() {
        _contacts = contacts;
        _filteredContacts = contacts;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Permission denied to read contacts")),
      );
    }
  }

  void filterContacts() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredContacts = _contacts;
      } else {
        _filteredContacts = _contacts.where((contact) {
          String name = contact.displayName.toLowerCase();
          return name.contains(query);
        }).toList();
      }
    });
  }

  // ✅ Toggle single contact selection
  void toggleSelection(String id) {
    setState(() {
      if (_selectedContacts.contains(id)) {
        _selectedContacts.remove(id);
      } else {
        _selectedContacts.add(id);
      }
    });
  }

  // ✅ Toggle group selection by first letter
  void toggleGroupSelection(String firstLetter) {
    bool allSelected = _filteredContacts
        .where((c) => c.displayName.isNotEmpty &&
        c.displayName[0].toUpperCase() == firstLetter)
        .every((c) => _selectedContacts.contains(c.id));

    setState(() {
      if (allSelected) {
        // Deselect all in this group
        _filteredContacts
            .where((c) => c.displayName.isNotEmpty &&
            c.displayName[0].toUpperCase() == firstLetter)
            .forEach((c) => _selectedContacts.remove(c.id));
      } else {
        // Select all in this group
        _filteredContacts
            .where((c) => c.displayName.isNotEmpty &&
            c.displayName[0].toUpperCase() == firstLetter)
            .forEach((c) => _selectedContacts.add(c.id));
      }
    });
  }

  // ✅ Print selected contacts
  Future<void> _printSelectedContacts() async {
    if (_selectedContacts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No contacts selected")),
      );
      return;
    }

    // Filter selected contacts
    List<Contact> selected = _contacts
        .where((c) => _selectedContacts.contains(c.id))
        .toList();

    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        margin: const pw.EdgeInsets.all(24),
        build: (pw.Context context) {
          return selected.map((contact) {
            String phones = contact.phones.isNotEmpty
                ? contact.phones.map((p) => p.number).join(", ")
                : "No number";
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  contact.displayName,
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  phones,
                  style: pw.TextStyle(
                    fontSize: 16,
                  ),
                ),
                pw.SizedBox(height: 12),
              ],
            );
          }).toList();
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
    );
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
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: Column(
              children: [
                SizedBox(height: 46),

                // ==== Top bar ====
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFF6B89E6),
                          fontFamily: 'Ubanto',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          "Scan Editor",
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
                      onTap: _printSelectedContacts, // ✅ Print button
                      child: Text(
                        "Print",
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFF6B89E6),
                          fontFamily: 'Ubanto',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 22),

                // ==== Search Bar ====
                Container(
                  height: 36,
                  decoration: BoxDecoration(
                    color: Color(0xff1F767680),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 8),
                      Image.asset("assets/images/search.png",
                          height: 16, width: 16),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          textAlignVertical: TextAlignVertical.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Ubanto',
                            fontWeight: FontWeight.w400,
                          ),
                          decoration: InputDecoration(
                            isCollapsed: true,
                            border: InputBorder.none,
                            hintText: "Search...",
                            hintStyle: TextStyle(
                              color: Color(0xff8E8E93),
                              fontSize: 14,
                              fontFamily: 'Ubanto',
                              fontWeight: FontWeight.w400,
                            ),
                            contentPadding: EdgeInsets.symmetric(horizontal: 8),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 16),

                // ==== Contact List ====
                Expanded(
                  child: _filteredContacts.isEmpty
                      ? Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFF6B89E6),
                      ))
                      : ListView.builder(
                    itemCount: _filteredContacts.length,
                    itemBuilder: (context, index) {
                      Contact contact = _filteredContacts[index];

                      String firstLetter = contact.displayName.isNotEmpty
                          ? contact.displayName[0].toUpperCase()
                          : "#";

                      bool showHeader = index == 0 ||
                          firstLetter !=
                              _filteredContacts[index - 1]
                                  .displayName[0]
                                  .toUpperCase();

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ==== Header with Select All ====
                          if (showHeader)
                            GestureDetector(
                              onTap: () => toggleGroupSelection(firstLetter),
                              child: Container(
                                height: 40,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Color(0xffF2F2F7),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                padding: EdgeInsets.symmetric(horizontal: 12),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      firstLetter,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black54,
                                      ),
                                    ),
                                    Builder(
                                      builder: (_) {
                                        bool allSelected = _filteredContacts
                                            .where((c) =>
                                        c.displayName.isNotEmpty &&
                                            c.displayName[0].toUpperCase() ==
                                                firstLetter)
                                            .every((c) =>
                                            _selectedContacts.contains(c.id));

                                        return Text(
                                          allSelected ? "Deselect All" : "Select All",
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Color(0xFF6B89E6),
                                            fontFamily: 'Ubanto',
                                            fontWeight: FontWeight.w600,
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),

                          // ==== Contact Tile ====
                          ListTile(
                            title: Text(
                              contact.displayName,
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                                fontFamily: 'Ubanto',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: contact.phones.isNotEmpty
                                ? Text(contact.phones.first.number)
                                : Text("No number"),
                            trailing: _selectedContacts.contains(contact.id)
                                ? Icon(Icons.check_circle, color: Colors.blue)
                                : Icon(Icons.radio_button_unchecked, color: Colors.white),
                            onTap: () => toggleSelection(contact.id),
                          ),
                        ],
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

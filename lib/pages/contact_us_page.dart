import 'dart:typed_data';

import 'package:crestview_wealth/components/app_footer.dart';
import 'package:crestview_wealth/components/legal.dart';
import 'package:crestview_wealth/components/my_drawer.dart';
import 'package:crestview_wealth/components/responsive.dart';
import 'package:crestview_wealth/components/top_bar.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'dart:html' as html;

class ContactUsPage extends StatelessWidget {
  ContactUsPage({super.key});

  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _globalKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _globalKey,
      appBar: AppBar(
        leading: Image.asset('clone/crest2.png'),
        centerTitle: false,
        title: Text(
          'Crestview',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 26,
            color: Colors.white,
          ),
        ),
        toolbarHeight: Responsive.isMobile(context) ? 70 : 100,
        backgroundColor: Color(0xFF223B2E),
        elevation: 0,
        actions: [
          Responsive.isMobile(context)
              ? Padding(
                  padding: EdgeInsets.only(right: 13),
                  child: IconButton(
                    color: Colors.white,
                    onPressed: () {
                      _globalKey.currentState!.openEndDrawer();
                    },
                    icon: Icon(
                      Icons.menu,
                      //  color: const Color(0xFF223B2E),
                      size: 30,
                    ),
                  ),
                )
              : TopBar(scrollController: _scrollController),
        ],
      ),
      endDrawer: Responsive.isMobile(context)
          ? MyDrawer(scrollController: _scrollController)
          : null,

      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 80),

                  Text(
                    'Contact Us',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade900,
                      fontSize: 40,
                    ),
                  ),
                  SizedBox(height: 40),

                  Contact(),
                  SizedBox(height: 40),
                  AppFooter(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Contact extends StatefulWidget {
  Contact({super.key});

  @override
  State<Contact> createState() => _ContactState();
}

class _ContactState extends State<Contact> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final subjectController = TextEditingController();
  final messageController = TextEditingController();

  Uint8List? fileBytes;
  String? fileName;
  bool isSending = false;

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(withData: true);

    if (result != null) {
      setState(() {
        fileBytes = result.files.first.bytes;
        fileName = result.files.first.name;
      });
    }
  }

  // to send email

  void submitForm() {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        subjectController.text.isEmpty ||
        messageController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    setState(() => isSending = true);

    // Create HTML form
    final form = html.FormElement()
      ..action = 'https://formly.email/submit'
      ..method = 'POST'
      ..enctype = 'multipart/form-data';

    form.append(
      html.InputElement()
        ..type = 'hidden'
        ..name = 'access_key'
        ..value = '244e253319114fb0bf9844f4f9e7c21f',
    );

    form.append(
      html.InputElement()
        ..name = 'Email submition from crestview PW'
        ..value = 'crestviewwealth.com',
    );

    // Add text fields
    form.append(
      html.InputElement()
        ..name = 'name'
        ..value = nameController.text,
    );
    form.append(
      html.InputElement()
        ..name = 'email'
        ..value = emailController.text,
    );

    form.append(
      html.InputElement()
        ..name = 'subject'
        ..value = subjectController.text,
    );

    form.append(
      html.TextAreaElement()
        ..name = 'message'
        ..value = messageController.text,
    );

    // Add file attachment if present
    // if (fileBytes != null && fileName != null) {
    //   final blob = html.Blob([fileBytes]);
    //   final file = html.File([blob], fileName!);

    //   final dataTransfer = html.DataTransfer();
    //   dataTransfer.items?.add(file);

    //   final fileInput = html.FileUploadInputElement()
    //     ..name = 'attachment'
    //     ..files = dataTransfer.files;

    //   form.append(fileInput);
    // }

    // Append form to document, submit, then remove it
    html.document.body!.append(form);
    form.submit();
    form.remove();
    form.reset();

    setState(() {
      isSending = false;
      fileBytes = null;
      fileName = null;
      nameController.clear();
      emailController.clear();
      messageController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Query submitted successfully')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: Responsive.isMobile(context)
              ? Responsive.widthOfScreen(context) * 0.9
              : Responsive.widthOfScreen(context) * 0.52,
          child: DecoratedBox(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(color: Colors.grey, blurRadius: 5, spreadRadius: 3),
              ],
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ContactForms('name', 1, 'Your Name', emailController),
                    ContactForms('Email', 1, 'Your Email', nameController),
                    ContactForms(
                      'Subject',
                      1,
                      'Your Subject',
                      subjectController,
                    ),
                    ContactForms(
                      'Message',
                      4,
                      'Your Message',
                      messageController,
                    ),
                    Row(
                      children: [
                        // ElevatedButton(
                        //   onPressed: pickFile,
                        //   child: Text(
                        //     fileName == null
                        //         ? 'Attach Document'
                        //         : fileName!,
                        //   ),
                        // ),
                        OutlinedButton(
                          style: ButtonStyle(),
                          onPressed: isSending ? null : submitForm,
                          child: Text(
                            isSending ? 'Submiting...' : 'Submit',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget ContactForms(
    name,
    maxLine,
    hintText,
    TextEditingController controller,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: 0),
      child: SizedBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),

            Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: TextField(
                controller: controller,
                maxLines: maxLine,
                decoration: InputDecoration(
                  hintText: hintText,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green.shade900),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'dart:typed_data';

import 'package:crestview_wealth/components/responsive.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

import 'dart:html' as html;

// import 'dart:typed_data';

class GetInTouch extends StatefulWidget {
  GetInTouch({super.key});

  @override
  State<GetInTouch> createState() => _GetInTouchState();
}

class _GetInTouchState extends State<GetInTouch> {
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

  //
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.isMobile(context) ? 25 : 0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Get In Touch',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.green.shade900,
              fontSize: 19,
            ),
          ),
          Text(
            'Get In Touch For Any Query',
            style: TextStyle(
              // fontWeight: FontWeight.w300,
              color: Colors.green.shade900,
              fontSize: 40,
            ),
          ),

          SizedBox(height: Responsive.isMobile(context) ? 25 : 50),
          Wrap(
            children: [
              SizedBox(
                width: Responsive.isMobile(context)
                    ? Responsive.widthOfScreen(context)
                    : Responsive.widthOfScreen(context) / 4,
                height: Responsive.isMobile(context)
                    ? Responsive.heightOfScreen(context) * 0.63
                    : Responsive.heightOfScreen(context) - 70,

                child: Column(
                  children: [
                    _DecoratedBox(
                      context,
                      Icons.location_on,
                      'Our Head Office',
                      '6540 Alliance Dr 120\n Rockwall, TX 75032',
                    ),
                    SizedBox(height: 30),
                    _DecoratedBox(
                      context,
                      Icons.call,
                      'Call for Help',
                      '+012 345 6789',
                    ),
                    SizedBox(height: 30),

                    _DecoratedBox(
                      context,
                      Icons.email,
                      'Email for Information',
                      'info@crestviewwealth.com',
                    ),
                  ],
                ),
              ),

              SizedBox(
                width: Responsive.isMobile(context)
                    ? Responsive.widthOfScreen(context) * 0.9
                    : Responsive.widthOfScreen(context) * 0.52,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 5,
                        spreadRadius: 3,
                      ),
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
                          ContactForm('name', 1, 'Your Name', emailController),
                          ContactForm('Email', 1, 'Your Email', nameController),
                          ContactForm(
                            'Subject',
                            1,
                            'Your Subject',
                            subjectController,
                          ),
                          ContactForm(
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
          ),
        ],
      ),
    );
  }

  Widget _DecoratedBox(
    BuildContext context,
    icon,
    String mainText,
    String text,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: SizedBox(
        width: Responsive.isMobile(context)
            ? Responsive.widthOfScreen(context)
            : Responsive.widthOfScreen(context) / 5,
        child: DecoratedBox(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(color: Colors.grey, blurRadius: 3, spreadRadius: 2),
            ],
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 30),
            child: Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 3,
                        // spreadRadius: 2,
                      ),
                    ],
                    //  borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  child: Icon(icon, color: Colors.green, size: 30),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        mainText,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      Text(text, maxLines: 3),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget ContactForm(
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

  //
}

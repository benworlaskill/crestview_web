import 'dart:typed_data';

import 'package:crestview_wealth/components/responsive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import 'dart:html' as html;

class PagesCareers2 extends StatelessWidget {
  const PagesCareers2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(Icons.arrow_back_ios),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          'Back to Careers',
                          style: TextStyle(color: Colors.green.shade900),
                        ),
                      ),
                    ],
                  ),

                  ContainerCareer2(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ContainerCareer2 extends StatefulWidget {
  ContainerCareer2({super.key});

  @override
  State<ContainerCareer2> createState() => _ContainerCareerState();
}

class _ContainerCareerState extends State<ContainerCareer2> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  //
  Uint8List? fileBytes;
  String? fileName;
  bool isSending = false;

  //
  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(withData: true);

    if (result != null) {
      setState(() {
        fileBytes = result.files.first.bytes;
        fileName = result.files.first.name;
      });
    }
  }

  //
  void submitForm() {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        phoneController.text.isEmpty ||
        addressController.text.isEmpty) {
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
        ..name = 'phone'
        ..value = phoneController.text,
    );

    form.append(
      html.InputElement()
        ..name = 'subject'
        ..value = 'New Rseume submitted',
    );

    form.append(
      html.TextAreaElement()
        ..name = 'address'
        ..value = addressController.text,
    );

    // Add file attachment if present
    if (fileBytes != null && fileName != null) {
      final blob = html.Blob([fileBytes]);
      final file = html.File([blob], fileName!);

      final dataTransfer = html.DataTransfer();
      dataTransfer.items?.add(file);

      final fileInput = html.FileUploadInputElement()
        ..name = 'attachment'
        ..files = dataTransfer.files;

      form.append(fileInput);
    }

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
      addressController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Query submitted successfully')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: Responsive.isMobile(context)
          ? Responsive.widthOfScreen(context)
          : Responsive.widthOfScreen(context) / 2,
      child: DecoratedBox(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(blurRadius: 4, spreadRadius: 2, color: Colors.green),
          ],
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.isMobile(context) ? 25 : 15,
            vertical: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 25),
              Text(
                'About the Role',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
              ),
              Text(
                'The Remote Data Entry Clerk at Crestview Wealth plays a crucial role in ensuring the accuracy and efficiency of our client and financial data systems. You’ll help maintain the firm’s operational integrity by entering, updating, and verifying information used by our advisory teams and finance departments. Attention to detail, reliability, and discretion are key in this role.',
              ),
              qualRol(
                'Responsibilities',
                ' • Enter, verify, and update financial and client data into secure databases. \n • Assist in maintaining digital records and reporting spreadsheets. \n • Review data for accuracy, completeness, and consistency. \n • Communicate with supervisors to resolve discrepancies or missing information. \n • Protect confidential information following company data privacy standards.',
              ),

              qualRol(
                'Qualifications',
                ' • High school diploma or equivalent required; associate’s or bachelor’s degree preferred (not required). \n • At least 1–2 years of data entry or administrative experience preferred. \n • Strong attention to detail and ability to maintain accuracy under deadlines. \n • Proficiency in Excel, Google Sheets, and CRM systems. \n • Excellent written communication and confidentiality awareness.',
              ),

              qualRol(
                'Benefits',
                ' • Competitive pay: \$3,500 bi-weekly. \n • Bonuses for tasks completed with high ratings. \n • Fully remote; flexible schedule and professional development support.',
              ),

              Divider(thickness: 2),

              Text(
                'Application',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade900,
                  fontSize: 30,
                ),
              ),

              SizedBox(height: 10),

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
                          contactForms(
                            'Full name',
                            1,
                            'Your Name',
                            nameController,
                          ),
                          contactForms(
                            'Email',
                            1,
                            'Your Email',
                            emailController,
                          ),
                          contactForms(
                            'Phone number',
                            1,
                            'Your Phone Number',
                            phoneController,
                          ),
                          contactForms(
                            'Full address (Street, City, State, ZIP)',
                            2,
                            'Your Address',
                            addressController,
                          ),
                          Row(
                            children: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: LinearBorder(),
                                ),
                                onPressed: pickFile,
                                child: Text(
                                  fileName == null
                                      ? 'Choose File(Your Resume)'
                                      : fileName!,
                                  style: TextStyle(
                                    color: Colors.green.shade900,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 15),

                          //
                          Text(
                            'We take candidate privacy seriously. Uploaded documents are used only for background verification and will be handled confidentially.',
                          ),

                          SizedBox(height: 10),

                          //
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF223B2E),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(10),
                              ),
                            ),
                            onPressed: isSending ? null : submitForm,
                            child: Text(
                              isSending ? 'Submiting...' : 'Submit Application',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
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
        ),
      ),
    );
  }

  Widget qualRol(String main, String subText) {
    return Column(
      children: [
        Text(main, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        SizedBox(height: 20),

        Text(subText),
      ],
    );
  }

  // submit form
  Widget contactForms(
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

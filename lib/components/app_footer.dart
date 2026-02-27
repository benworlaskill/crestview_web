import 'package:crestview_wealth/components/footer_routes.dart';
import 'package:crestview_wealth/components/responsive.dart';
import 'dart:html' as html;
import 'package:flutter/material.dart';

class AppFooter extends StatefulWidget {
  const AppFooter({super.key});

  @override
  State<AppFooter> createState() => _AppFooterState();
}

class _AppFooterState extends State<AppFooter> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF223B2E),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Top Sections
          Wrap(
            spacing: 60,
            runSpacing: 40,
            children: [
              brandSection(),
              footerSection('Quick Links', [
                'About Us',
                'Who We Serve',
                'Meet the Team',
                'Case Studies',
                'FAQs',
                'Contact',
              ]),
              footerSection('Legal', [
                'Terms of Use',
                'Privacy Policy',
                'Disclosures',
                'Form ADV',
                'Cookie Policy',
              ]),
              contactSection(),
              NewsletterSection(),
            ],
          ),

          const SizedBox(height: 40),

          /// Bottom Row
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.spaceBetween,
            children: [
              socialIcons(),
              const Text(
                '© 2026 Crestview Wealth. All rights reserved.',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class FooterLink extends StatefulWidget {
  final String label;

  const FooterLink(this.label, {super.key});

  @override
  State<FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<FooterLink> {
  TextEditingController newsLetterController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: footerRouteMap.containsKey(widget.label)
          ? () => Navigator.push(
              context,
              MaterialPageRoute(builder: footerRouteMap[widget.label]!),
            )
          : null,
      child: Text(
        widget.label,
        style: const TextStyle(color: Colors.white, fontSize: 14),
      ),
    );
  }
}

Widget footerSection(String title, List<String> items) {
  return SizedBox(
    width: 200,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF9BE870),
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 14),

        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: FooterLink(item),
          ),
        ),
      ],
    ),
  );
}

Widget brandSection() {
  return SizedBox(
    width: 240,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset('clone/crest2.png', height: 60),
        const SizedBox(height: 14),
        const Text(
          'Guiding Your Wealth with Wisdom',
          style: TextStyle(color: Colors.white70),
        ),
      ],
    ),
  );
}

Widget contactSection() {
  return SizedBox(
    width: 260,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Contact',
          style: TextStyle(
            color: Color(0xFF9BE870),
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 14),

        Row(
          children: [
            FooterLink('Email: '),
            Text(
              'info@crestviewwealth.com',
              style: TextStyle(
                color: Colors.green.shade900,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            FooterLink('Phone'),
            Text(
              '+1(228)3249221',
              style: TextStyle(
                color: Colors.green.shade900,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FooterLink('Address: '),
            Text(
              '6540 Alliance Dr 120\n Rockwall, TX 75032',
              style: TextStyle(
                color: Colors.green.shade900,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

// send mail

class NewsletterSection extends StatefulWidget {
  const NewsletterSection({super.key});

  @override
  State<NewsletterSection> createState() => _NewsletterSectionState();
}

class _NewsletterSectionState extends State<NewsletterSection> {
  TextEditingController newsLetterController = TextEditingController();
  bool isSending = false;

  void submitForm() {
    if (newsLetterController.text.isEmpty) {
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
        ..name = 'email'
        ..value = newsLetterController.text,
    );

    form.append(
      html.TextAreaElement()
        ..name = 'message'
        ..value = 'News letter Email',
    );

    // Append form to document, submit, then remove it
    html.document.body!.append(form);
    form.submit();
    form.remove();
    form.reset();

    setState(() {
      isSending = false;

      newsLetterController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Query submitted successfully')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Newsletter',
            style: TextStyle(
              color: Color(0xFF9BE870),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: newsLetterController,
            decoration: InputDecoration(
              hintText: 'Your email address',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9BE870),
                foregroundColor: Colors.black,
              ),
              onPressed: () {
                submitForm();
              },
              child: const Text('Subscribe'),
            ),
          ),
        ],
      ),
    );
  }
}

Widget socialIcons() {
  return Row(
    children: const [
      Icon(Icons.facebook, color: Colors.white),
      SizedBox(width: 16),
      Icon(Icons.linked_camera, color: Colors.white),
      SizedBox(width: 16),
      Icon(Icons.play_circle, color: Colors.white),
    ],
  );
}

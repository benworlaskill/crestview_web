import 'package:crestview_wealth/pages/frequest_question_page.dart';
import 'package:crestview_wealth/pages/home_page.dart';
import 'package:crestview_wealth/pages/our_story_page.dart';
import 'package:crestview_wealth/pages/teams_page.dart';
import 'package:crestview_wealth/pages/who_we_serve_page.dart';
import 'package:flutter/material.dart';

final Map<String, WidgetBuilder> footerRouteMap = {
  // Quick Links
  'About Us': (context) => OurStoryPage(),
  'Who We Serve': (context) => WhoWeServePage(),
  'Meet the Team': (context) => TeamsPage(),
  'Case Studies': (context) => HomePage(),
  'FAQs': (context) => FrequestQuestionPage(),
  'Contact': (context) => HomePage(),

  // Legal
  'Terms of Use': (context) => HomePage(),
  'Privacy Policy': (context) => HomePage(),
  'Disclosures': (context) => HomePage(),
  'Form ADV': (context) => HomePage(),
  'Cookie Policy': (context) => HomePage(),

  // Contact (optional pages)
  'Email': (context) => HomePage(),
  'Phone': (context) => HomePage(),
  'Address': (context) => HomePage(),
};

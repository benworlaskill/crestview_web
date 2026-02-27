import 'package:crestview_wealth/components/responsive.dart';
import 'package:crestview_wealth/pages/awards_page.dart';
import 'package:crestview_wealth/pages/business_page.dart';
import 'package:crestview_wealth/pages/careers_page.dart';
import 'package:crestview_wealth/pages/contact_us_page.dart';
import 'package:crestview_wealth/pages/frequest_question_page.dart';
import 'package:crestview_wealth/pages/home_page.dart';
import 'package:crestview_wealth/pages/insights_page.dart';
import 'package:crestview_wealth/pages/investment_page.dart';
import 'package:crestview_wealth/pages/legal_page.dart';
import 'package:crestview_wealth/pages/our_process_page.dart';
import 'package:crestview_wealth/pages/our_story_page.dart';
import 'package:crestview_wealth/pages/tax_page.dart';
import 'package:crestview_wealth/pages/teams_page.dart';
import 'package:crestview_wealth/pages/wealth_planning_page.dart';
import 'package:crestview_wealth/pages/who_we_serve_page.dart';
import 'package:flutter/material.dart';

class TopBar extends StatelessWidget {
  final ScrollController scrollController;
  TopBar({super.key, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    bool isMobile = Responsive.isMobile(context);
    return isMobile
        ? Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: TopBarData(scrollController, context, isMobile: true),
            ),
          )
        : Row(children: TopBarData(scrollController, context));
  }

  List<Widget> TopBarData(
    ScrollController scrollController,
    BuildContext context, {
    bool isMobile = false,
  }) {
    int ScrollDuration = isMobile ? 800 : 500;

    return [
      Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: isMobile ? 20 : 0,
        ),
        child: TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          },
          child: Text(
            "Home",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
      Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: isMobile ? 20 : 0,
        ),
        child: PopupMenuButton<String>(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'About',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Icon(Icons.arrow_drop_down, color: Colors.white),
            ],
          ),
          onSelected: (value) {
            if (value == 'Our Story') {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => OurStoryPage()),
              );
            }
            if (value == 'Our Process') {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => OurProcessPage()),
              );
            }
            if (value == 'Who We Serve') {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => WhoWeServePage()),
              );
            }
            if (value == 'Meet The Team') {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TeamsPage()),
              );
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(value: 'Our Story', child: Text('Our Story')),

            PopupMenuItem(value: 'Our Process', child: Text('Our Process')),

            PopupMenuItem(value: 'Who We Serve', child: Text('Who We Serve')),

            PopupMenuItem(value: 'Meet The Team', child: Text('Meet The Team')),
          ],
        ),
      ),

      Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: isMobile ? 20 : 0,
        ),
        child: PopupMenuButton<String>(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Services',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Icon(Icons.arrow_drop_down, color: Colors.white),
            ],
          ),
          onSelected: (value) {
            if (value == 'Wealth Planning') {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => WealthPlanningPage()),
              );
            }
            if (value == 'Investment Management') {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => InvestmentPage()),
              );
            }
            if (value == 'Tax, Estate & Legacy Strategy') {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TaxPage()),
              );
            }
            if (value == 'Business & Liquidity Planning') {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BusinessPage()),
              );
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'Wealth Planning',
              child: Text('Wealth Planning'),
            ),

            PopupMenuItem(
              value: 'Investment Management',
              child: Text('Investment Management'),
            ),

            PopupMenuItem(
              value: 'Tax, Estate & Legacy Strategy',
              child: Text('Tax, Estate & Legacy Strategy'),
            ),

            PopupMenuItem(
              value: 'Business & Liquidity Planning',
              child: Text('Business & Liquidity Planning'),
            ),
          ],
        ),
      ),

      Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: isMobile ? 20 : 0,
        ),
        child: PopupMenuButton<String>(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Reviews',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Icon(Icons.arrow_drop_down, color: Colors.white),
            ],
          ),
          onSelected: (value) {
            if (value == 'Awards & Press') {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AwardsPage()),
              );
            }
            if (value == 'Case Studies') {
              Navigator.pop(context);
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomePage()),
              );
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'Awards & Press',
              child: Text('Awards & Press'),
            ),

            PopupMenuItem(value: 'Case Studies', child: Text('Case Studies')),
          ],
        ),
      ),

      Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: isMobile ? 20 : 0,
        ),
        child: PopupMenuButton<String>(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Resources',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Icon(Icons.arrow_drop_down, color: Colors.white),
            ],
          ),
          onSelected: (value) {
            if (value == 'Careers') {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CareersPage()),
              );
            }
            if (value == 'The Crestview Blog/Insights') {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => InsightsPage()),
              );
            }
            if (value == 'Frequently Asked Questions') {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FrequestQuestionPage()),
              );
            }
            if (value == 'Legal') {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LegalPage()),
              );
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(value: 'Careers', child: Text('Careers')),

            PopupMenuItem(
              value: 'The Crestview Blog/Insights',
              child: Text('The Crestview Blog/Insights'),
            ),

            PopupMenuItem(
              value: 'Frequently Asked Questions',
              child: Text('Frequently Asked Questions'),
            ),

            PopupMenuItem(value: 'Legal', child: Text('Legal')),
          ],
        ),
      ),

      Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: isMobile ? 20 : 0,
        ),
        child: PopupMenuButton<String>(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Contact',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Icon(Icons.arrow_drop_down, color: Colors.white),
            ],
          ),
          onSelected: (value) {
            if (value == 'Become A Client') {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomePage()),
              );
            }
            if (value == 'Contact Us') {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ContactUsPage()),
              );
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'Become A Client',
              child: Text('Become A Client'),
            ),

            PopupMenuItem(value: 'Contact Us', child: Text('Contact Us')),
          ],
        ),
      ),

      Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: isMobile ? 20 : 0,
        ),
        child: TextButton(
          onPressed: () {},
          child: Text(
            "Client Login",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    ];
  }
}

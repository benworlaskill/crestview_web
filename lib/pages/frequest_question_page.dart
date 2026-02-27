import 'package:flutter/material.dart';

import 'package:crestview_wealth/components/my_drawer.dart';
import 'package:crestview_wealth/components/app_footer.dart';
import 'package:crestview_wealth/components/responsive.dart';

import 'package:crestview_wealth/components/top_bar.dart';

class FrequestQuestionPage extends StatelessWidget {
  FrequestQuestionPage({super.key});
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
                  SizedBox(height: 40),
                  Text(
                    'Frequently Asked Questions',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade900,
                      fontSize: 20,
                    ),
                  ),

                  Text(
                    'Your questions, clearly answered.',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade900,
                      fontSize: 25,
                    ),
                  ),
                  FAQSection(),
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

//

class FAQSection extends StatefulWidget {
  const FAQSection({super.key});

  @override
  State<FAQSection> createState() => _FAQSectionState();
}

class _FAQSectionState extends State<FAQSection> {
  // Store which tile is open
  int openedIndex = -1;

  final List<Map<String, String>> faqList = [
    {
      "question": "What services does Crestview Wealth offer?",
      "answer":
          "We offer comprehensive services including Wealth Planning, Investment Management, Tax & Estate Strategy, Business & Liquidity Planning, and Legacy Consulting.",
    },
    {
      "question": "How do I become a client?",
      "answer":
          "Visit our “Become a Client” page and complete the onboarding form. One of our advisors will reach out for a discovery call.",
    },
    {
      "question": "Is there a minimum investment amount?",
      "answer":
          "Typically, our services begin at \$500,000 in investable assets, but we make considerations for emerging clients with complex planning needs.",
    },
    {
      "question": "Can you help with business exit planning?",
      "answer":
          "Yes. We specialize in business and liquidity planning including succession planning, tax optimization, and reinvestment strategy post-exit.",
    },
    {
      "question": "Do you offer advice on cryptocurrency investments?",
      "answer":
          "Yes, we offer digital asset advisory as part of our modern investment management services, tailored to fit your risk profile and long-term objectives.",
    },
    {
      "question": "How often do I meet with my advisor?",
      "answer":
          "We recommend quarterly reviews, but meetings are flexible based on your preferences—virtual, in-person, or by phone.",
    },
    {
      "question": "Are you a fiduciary?",
      "answer":
          "Yes. As a Registered Investment Adviser (RIA), we are legally and ethically obligated to act in your best interest at all times.",
    },

    {
      "question": "How do I access my account or documents securely?",
      "answer":
          "You'll have access to our secure client portal where you can track performance, upload documents, and message your advisor directly.",
    },

    {
      "question": "Do you work with clients outside of Texas?",
      "answer":
          "Yes, we serve clients nationwide through our network of regional offices and secure digital communication tools.",
    },

    {
      "question": "Can you work with my CPA or attorney?",
      "answer":
          "Absolutely. We collaborate with your existing team to ensure an integrated and holistic financial strategy.",
    },

    {
      "question": "Do you charge for consultations?",
      "answer":
          "Yes. We offer a complimentary 15-minute introductory call to determine fit. For a full 60-minute consultation with one of our senior advisors, we charge a \$500 flat fee. This consultation includes a deep-dive into your financial picture and actionable insights. If you become a client, the fee is credited toward your first advisory invoice.",
    },

    {
      "question": "What are your ongoing fees for wealth management?",
      "answer":
          "Our fees are typically based on a percentage of assets under management (AUM). This usually ranges from 0.75% to 1.25% annually, depending on portfolio size and complexity. We believe in full transparency, all fees are disclosed up front with no hidden costs.",
    },

    {
      "question":
          "Are there any additional charges outside of your advisory fee?",
      "answer":
          "Aside from our advisory fee, there may be third-party custodial or fund-related fees depending on your portfolio. We do not receive commissions or kickbacks from fund providers, and we will always disclose all potential costs before you invest.",
    },

    {
      "question":
          "Can I get a one-time financial plan without ongoing management?",
      "answer":
          "Yes. We offer one-time financial planning engagements starting at \$3,000. These include comprehensive assessments of your finances, recommendations, and a roadmap to help you move forward independently.",
    },

    {
      "question": "Is Crestview Wealth a fiduciary?",
      "answer":
          "Yes. As a Registered Investment Advisor (RIA), we are legally and ethically required to act in your best interest. Your success is our sole priority, we do not receive commissions or third-party incentives.",
    },

    {
      "question": "What is your onboarding process like?",
      "answer":
          "Our onboarding begins with a discovery consultation, followed by a tailored proposal. Once engaged, we gather relevant documents, set financial goals, and begin building your custom wealth strategy. Onboarding typically takes 2-3 weeks.",
    },

    {
      "question": "Can I leave or switch plans at any time?",
      "answer":
          "Absolutely. Our agreements are non-binding and can be canceled at any time with written notice. We believe you should stay with us because of value, not obligation.",
    },

    {
      "question": "Do I need to be located in Texas to work with you?",
      "answer":
          "No — while our headquarters are in Rockwall, TL, we serve clients nationwide through secure virtual meetings, phone consultations, and our online client portal.",
    },

    {
      "question":
          "What services are included in your ongoing advisory relationships?",
      "answer":
          "Ongoing advisory relationships include portfolio management, retirement planning, tax optimization strategies, estate and legacy planning, risk analysis, and annual or semi-annual strategy reviews all tailored to your specific needs.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: Responsive.isMobile(context)
          ? Responsive.widthOfScreen(context)
          : Responsive.widthOfScreen(context) / 2,
      child: ListView.builder(
        shrinkWrap: true,
        padding: const EdgeInsets.all(20),
        itemCount: faqList.length,
        itemBuilder: (context, index) {
          bool isOpen = openedIndex == index;

          return Container(
            margin: const EdgeInsets.only(bottom: 18), // space between items
            child: Column(
              children: [
                // Question Box
                GestureDetector(
                  onTap: () {
                    setState(() {
                      openedIndex = isOpen ? -1 : index;
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 18,
                    ),
                    color: Colors.grey.shade200,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            faqList[index]["question"]!,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ),
                        Icon(
                          isOpen
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                ),

                // Answer Box (Expanded)
                if (isOpen)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    child: Text(
                      faqList[index]["answer"]!,
                      style: const TextStyle(fontSize: 14, height: 1.5),
                    ),
                  ),

                // Divider Line
                Container(height: 1, color: Colors.grey.shade300),
              ],
            ),
          );
        },
      ),
    );
  }
}

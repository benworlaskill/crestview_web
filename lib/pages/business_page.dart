import 'package:crestview_wealth/components/my_drawer.dart';
import 'package:crestview_wealth/components/app_footer.dart';
import 'package:crestview_wealth/components/responsive.dart';

import 'package:crestview_wealth/components/top_bar.dart';
import 'package:flutter/material.dart';

class BusinessPage extends StatelessWidget {
  BusinessPage({super.key});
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
                  BusinessPlanning(),
                  SizedBox(height: 80),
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

class BusinessPlanning extends StatelessWidget {
  const BusinessPlanning({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          SizedBox(height: 40),
          SizedBox(
            width: Responsive.isMobile(context)
                ? Responsive.widthOfScreen(context)
                : Responsive.widthOfScreen(context) * 0.6,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Business & Liquidity Planning ',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.green.shade900,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Empowering entrepreneurs through every stage of success.',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF223B2E),
                      fontSize: 30,
                    ),
                  ),

                  SizedBox(height: 50),

                  BusinessPlan(
                    mainText: 'Business Succession Planning',
                    subText:
                        "Whether you're preparing for retirement or exploring a leadership transition, we help design a succession strategy that preserves business value and ensures a smooth handoff. From family transitions to management buyouts, we protect your legacy and liquidity.",
                  ),

                  SizedBox(height: 30),

                  BusinessPlan(
                    mainText: 'Exit Strategy & Sale Readiness',
                    subText:
                        "Selling a business is a life-changing moment. We help prepare your business for sale, working alongside M&A advisors, legal teams, and tax professionals to optimize valuation, timing, deal structure, and post-sale planning.",
                  ),

                  SizedBox(height: 30),

                  BusinessPlan(
                    mainText: 'Pre-Liquidity Planning',
                    subText:
                        "Before a liquidity event, we put strategies in place to minimize taxes, shift wealth, and protect proceeds. This may include trust funding, charitable strategies, entity restructuring, or pre-transaction gifting all designed to maximize your outcomes.",
                  ),

                  SizedBox(height: 30),

                  BusinessPlan(
                    mainText: 'Post-Liquidity Investment Management',
                    subText:
                        "After the sale, the focus shifts from creating wealth to preserving and growing it. We design a new portfolio built around your personal financial goals, tax situation, risk preferences, and future aspirations transitioning you from operator to investor.",
                  ),

                  SizedBox(height: 30),

                  BusinessPlan(
                    mainText: 'Executive Compensation Strategies',
                    subText:
                        "We help business owners and key executives make the most of complex compensation packages, including stock options, RSUs, deferred comp, and equity plans ensuring tax efficiency and alignment with long-term goals.",
                  ),

                  SizedBox(height: 30),

                  BusinessPlan(
                    mainText: 'Key Person & Buy/Sell Agreements',
                    subText:
                        "Protect your business with proper insurance and partnership planning. We guide the structure and funding of key person coverage, buy/sell agreements, and business continuity solutions that guard against unexpected disruptions.",
                  ),

                  SizedBox(height: 30),

                  BusinessPlan(
                    mainText: 'Private Equity & Strategic Partnerships',
                    subText:
                        "We help evaluate and structure capital raises, strategic partnerships, and private equity deals ensuring you're aligned with the right partners and your long-term objectives. From negotiation to reinvestment, we're with you every step of the way.",
                  ),

                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BusinessPlan extends StatelessWidget {
  final String mainText;
  final String subText;

  const BusinessPlan({
    super.key,
    required this.mainText,
    required this.subText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          mainText,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF223B2E),
            fontSize: 25,
          ),
        ),
        SizedBox(height: 5),

        Text(subText, style: TextStyle(fontSize: 16)),
      ],
    );
  }
}

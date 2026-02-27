import 'package:crestview_wealth/components/my_drawer.dart';
import 'package:crestview_wealth/components/app_footer.dart';
import 'package:crestview_wealth/components/responsive.dart';

import 'package:crestview_wealth/components/top_bar.dart';
import 'package:flutter/material.dart';

class TaxPage extends StatelessWidget {
  TaxPage({super.key});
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
                children: [TaxPlanning(), SizedBox(height: 80), AppFooter()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TaxPlanning extends StatelessWidget {
  const TaxPlanning({super.key});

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
                    'Tax, Estate & Legacy Strategy',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.green.shade900,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Purposeful planning that outlives you.',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF223B2E),
                      fontSize: 30,
                    ),
                  ),

                  SizedBox(height: 50),

                  Taxs(
                    mainText: 'Comprehensive Tax Planning',
                    subText:
                        "Tax strategy is at the heart of preserving wealth. We evaluate your complete financial picture to implement tactics that reduce your liabilities from income tax and capital gains to estate and gift taxes. Our collaboration with your CPA or our in house tax experts ensures seamless, year-round planning.",
                  ),

                  SizedBox(height: 30),

                  Taxs(
                    mainText: 'Estate Design & Wealth Transfer',
                    subText:
                        "We help you craft a legacy that aligns with your intentions. Our estate strategies involve wills, trusts, gifting strategies, and multigenerational planning to ensure your wealth transitions efficiently, privately, and with minimal tax impact to the people and causes you care about.",
                  ),

                  SizedBox(height: 30),

                  Taxs(
                    mainText: 'Charitable Giving & Philanthropy',
                    subText:
                        "Giving is powerful when it's intentional. We help you structure donor-advised funds, private foundations, and charitable trusts that align with your personal values, maximize tax benefits, and make meaningful impact. Your generosity becomes part of your legacy.",
                  ),

                  SizedBox(height: 30),

                  Taxs(
                    mainText: 'Legacy Letters & Family Education',
                    subText:
                        "Beyond documents and numbers, legacy is about values. We guide you in creating legacy letters, conducting family wealth meetings, and fostering financial literacy across generations to ensure that your story, vision, and lessons live on.",
                  ),

                  SizedBox(height: 30),

                  Taxs(
                    mainText: 'Trust Administration & Fiduciary Coordination',
                    subText:
                        "Trust structures can be complex. We work with your legal advisors or trustees to administer and manage your trusts in accordance with your intent. We ensure proper funding, asset management, tax filings, and beneficiary communication.",
                  ),

                  SizedBox(height: 30),

                  Taxs(
                    mainText: 'Tax-Efficient Investment Structuring',
                    subText:
                        "Your investment strategy and tax plan should work hand in hand. We optimize asset location, harvest tax losses, and structure investments to reduce tax drag—helping you keep more of what you earn and grow.",
                  ),

                  SizedBox(height: 30),

                  Taxs(
                    mainText: 'Advanced Gifting & Wealth Transfers',
                    subText:
                        "For high-net-worth families, we design sophisticated gifting strategies—such as GRATs, IDGTs, and family partnerships—that support wealth transfer while taking advantage of available exemptions and valuation discounts.",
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

class Taxs extends StatelessWidget {
  String mainText;
  String subText;

  Taxs({super.key, required this.mainText, required this.subText});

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

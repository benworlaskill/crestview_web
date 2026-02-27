import 'package:crestview_wealth/components/my_drawer.dart';
import 'package:crestview_wealth/components/app_footer.dart';
import 'package:crestview_wealth/components/responsive.dart';

import 'package:crestview_wealth/components/top_bar.dart';
import 'package:flutter/material.dart';

class InvestmentPage extends StatelessWidget {
  InvestmentPage({super.key});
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
                children: [WealthPlanning(), SizedBox(height: 80), AppFooter()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WealthPlanning extends StatelessWidget {
  const WealthPlanning({super.key});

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
                    'Investment Management',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.green.shade900,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Strategic, personalized, performance driven.',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF223B2E),
                      fontSize: 30,
                    ),
                  ),

                  SizedBox(height: 50),

                  Investment(
                    mainText: 'Customized Portfolio Construction',
                    subText:
                        "We build every portfolio around your personal goals, liquidity needs, and risk tolerance. Our team diversifies across asset classes including equities, fixed income, and private placements while remaining focused on performance and purpose.",
                  ),

                  SizedBox(height: 30),

                  Investment(
                    mainText: 'Risk Management and Asset Allocation',
                    subText:
                        "Our strategic and tactical allocation framework helps manage volatility and keep your portfolio in sync with both the market and your milestones. We prioritize smart risk-adjusted returns through constant analysis and proactive adjustments.",
                  ),

                  SizedBox(height: 30),

                  Investment(
                    mainText: 'Tax-Efficient Investing',
                    subText:
                        "We optimize your investment structure for tax outcomes through asset location strategies, tax-loss harvesting, and close coordination with your CPA. Our goal: maximize net returns, not just market returns.",
                  ),

                  SizedBox(height: 30),

                  Investment(
                    mainText: 'Impact & ESG Investing',
                    subText:
                        "Your investments can reflect your values. We help build portfolios with Environmental, Social, and Governance (ESG) priorities supporting sustainability, diversity, or corporate ethics without sacrificing growth potential.",
                  ),

                  SizedBox(height: 30),

                  Investment(
                    mainText: 'Alternative Investments',
                    subText:
                        "Through access to hedge funds, private equity, venture capital, and real estate, we offer unique solutions for clients seeking diversified, long-term growth beyond the public markets.",
                  ),

                  SizedBox(height: 30),

                  Investment(
                    mainText: 'Cryptocurrency & Digital Asset Strategies',
                    subText:
                        "We support clients interested in blockchain-based investments, including Bitcoin and Ethereum. Whether it's portfolio integration, secure custody, or tax treatment, we guide you through this evolving space with expertise and caution.",
                  ),

                  SizedBox(height: 30),

                  Investment(
                    mainText: 'Ongoing Monitoring and Rebalancing',
                    subText:
                        "Markets change your plan shouldn't suffer. We provide continuous oversight of your portfolio, automatically rebalancing when needed to keep your strategy aligned and efficient.",
                  ),
                  SizedBox(height: 30),

                  Investment(
                    mainText: 'Behavioral Guidance and Investment Coaching',
                    subText:
                        "Staying invested during market turbulence is hard. Our advisors provide coaching and perspective to help you make calm, data-driven decisions that serve your long-term interests.",
                  ),
                  SizedBox(height: 30),

                  Investment(
                    mainText: 'Global Investment Perspectives',
                    subText:
                        "With an eye on global trends, we provide access to international opportunities and hedge geopolitical risks. Our global macro view enhances your diversification and keeps you ahead of the curve.",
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

class Investment extends StatelessWidget {
  String mainText;
  String subText;

  Investment({super.key, required this.mainText, required this.subText});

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

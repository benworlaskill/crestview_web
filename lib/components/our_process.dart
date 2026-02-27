import 'package:crestview_wealth/components/app_footer.dart';
import 'package:crestview_wealth/components/responsive.dart';
import 'package:flutter/material.dart';

class OurProcess extends StatelessWidget {
  OurProcess({super.key});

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
                    'OUR PROCESS',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF223B2E),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Your Financial Journey, Clearly Defined.',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF223B2E),
                      fontSize: 25,
                    ),
                  ),

                  SizedBox(height: 30),

                  Text(
                    'At Crestview Wealth, we don’t believe in one size fits all advice. Our process is structured, yet personalized designed to align your wealth with your values, ambitions, and transitions. Through a proven five step framework, we help you gain clarity, implement with precision, and evolve with purpose.',
                  ),

                  SizedBox(height: 50),

                  Process(
                    mainText: '1. Discover Defining What Matters Most',
                    subText:
                        'We begin with you. Through in-depth conversations and comprehensive data gathering, we work to understand your entire financial picture and your personal one. This phase is about listening: to your goals, challenges, family dynamics, business priorities, and legacy vision.',
                    text:
                        ' • Lifestyle needs and aspirations \n • Family structure and future intentions \n • Business ownership, liquidity planning \n • Investment and risk preferences \n • Tax exposure and estate complexity',
                  ),

                  SizedBox(height: 30),

                  Process(
                    mainText: '2. Design Strategic Planning with Precision',
                    subText:
                        'Using insight from discovery, we build a holistic wealth strategy that integrates financial planning, investment management, tax strategy, estate structuring, and more. Every recommendation is grounded in your goals, no assumptions, no sales pressure.',
                    text:
                        ' • A detailed wealth blueprint \n • Investment allocation strategy \n • Tax mitigation plan \n • Estate and legacy considerations \n • Cash flow modeling and scenario planning',
                  ),

                  SizedBox(height: 30),

                  Process(
                    mainText: '3. Implement Turning Strategy into Action',
                    subText:
                        'We coordinate all moving parts and partners, ensuring your strategy is executed efficiently and securely. From opening investment accounts to coordinating with estate attorneys and CPAs, we serve as your financial quarterback.',
                    text:
                        ' • Portfolio implementation and rebalancing \n • Legal and tax partner collaboration \n • Trust and estate documentation setup \n • Alternative and crypto asset integration \n • Insurance and protection planning',
                  ),

                  SizedBox(height: 30),

                  Process(
                    mainText: '4. Monitor, Stay Informed, Stay Aligned',
                    subText:
                        'Life and markets evolve. We stay in touch regularly, monitoring your strategy and adjusting as needed. You’ll have access to transparent reporting, regular reviews, and real-time updates on your financial plan and performance.',
                    text:
                        ' • Quarterly reviews and updates \n • Performance tracking and reporting \n • Tax-loss harvesting and optimization \n • Ongoing risk assessment and adjustment \n • Real-time access via your client dashboard',
                  ),

                  SizedBox(height: 30),

                  Process(
                    mainText: '5. Evolve A Partnership That Grows With You',
                    subText:
                        'As your life changes whether through a business sale, family milestone, or market shift your financial strategy should evolve too. We’re here through it all, ensuring your plan stays relevant, resilient, and reflective of your values.',
                    text:
                        ' • Adjust for life events and transitions \n • Reflect shifting goals or priorities \n • Update estate or philanthropic strategies \n • Plan generational wealth transfers',
                  ),

                  SizedBox(height: 30),

                  Text(
                    'Let’s Navigate What’s Next Together.',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 20,
                    ),
                  ),

                  Text(
                    'Your financial journey is personal. Our process ensures it stays purposeful.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Process extends StatelessWidget {
  String mainText;
  String subText;
  String text;
  Process({
    super.key,
    required this.mainText,
    required this.subText,
    required this.text,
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

        Text(subText, style: TextStyle(fontSize: 18)),

        SizedBox(height: 20),

        Text(text, style: TextStyle(fontSize: 18)),
      ],
    );
  }
}

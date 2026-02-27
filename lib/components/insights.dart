import 'package:crestview_wealth/components/responsive.dart';
import 'package:flutter/material.dart';

class Insights extends StatelessWidget {
  Insights({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Insights from Crestview Wealth',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green.shade900,
                fontSize: 22,
              ),
            ),

            Text(
              'Clarity, strategy, and guidance for your financial life.',
              style: TextStyle(color: Colors.green.shade900, fontSize: 40),
            ),

            SizedBox(height: 40),

            SizedBox(
              width: Responsive.isMobile(context)
                  ? Responsive.widthOfScreen(context)
                  : Responsive.widthOfScreen(context) / 2,
              child: Wrap(
                children: [
                  ourInsights(
                    mainText: 'How Market Volatility Creates Opportunity',
                    subText:
                        'Our CIO explains how short-term uncertainty leads to long-term advantages in diversified portfolios.',
                    text: 'By David L., July 2025',
                    onPressed: () {},
                  ),

                  ourInsights(
                    mainText: '5 Hidden Tax Mistakes Wealthy Families Make',
                    subText:
                        'Legacy planning can be undermined by these overlooked tax pitfalls. Here’s how we help clients avoid them.',
                    text: 'By Sarah T., July 2025',
                    onPressed: () {},
                  ),

                  ourInsights(
                    mainText:
                        'Diversifying with Crypto: A Modern Portfolio Strategy',
                    subText:
                        'We explore the role of digital assets in traditional investment frameworks, with a measured, risk-aware approach.',
                    text: 'By Michael B., July 2025',
                    onPressed: () {},
                  ),

                  ourInsights(
                    mainText: 'Business Succession: What Most Owners Overlook',
                    subText:
                        'he path to a successful business exit isn’t linear. Learn the five keys we use to guide owners to liquidity.',
                    text: 'By Karen D., June 2025',
                    onPressed: () {},
                  ),

                  ourInsights(
                    mainText: 'Upcoming Webinar: Legacy Beyond Wealth',
                    subText:
                        'Join our advisors as we discuss how to craft meaningful, generational impact through legacy strategy.',
                    text: 'By Crestview Team, July 2025',
                    onPressed: () {},
                  ),

                  ourInsights(
                    mainText: 'Quarterly Market Brief – Q2 2025',
                    subText:
                        "Inflation, interest rates, and earnings. What our analysts see ahead, and how we're positioning portfolios.",
                    text: 'By Research Team, July 2025',
                    onPressed: () {},
                  ),

                  ourInsights(
                    mainText:
                        'Advisor Q&A: Planning for Multigenerational Wealth',
                    subText:
                        'How we guide families to sustain wealth and purpose across generations with planning, education and trust structures.',
                    text: 'By Jessica W., June 2025',
                    onPressed: () {},
                  ),

                  ourInsights(
                    mainText:
                        'Behind the Scenes at Crestview Wealth: Culture & Vision',
                    subText:
                        'What drives our team, and how we maintain an uncompromising focus on the client-first ethos in all we do.',
                    text: 'By Editorial Team, July 2025',
                    onPressed: () {},
                  ),

                  ourInsights(
                    mainText:
                        'Planning Your Retirement in a High-Inflation Era',
                    subText:
                        'Clients are asking more than ever: What does retirement look like when inflation is sticky? Here’s our take.',
                    text: 'By George M., June 2025',
                    onPressed: () {},
                  ),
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

class ourInsights extends StatelessWidget {
  String mainText;
  String subText;
  String text;

  void Function()? onPressed;

  ourInsights({
    super.key,

    required this.mainText,
    required this.subText,
    required this.text,

    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15),
      child: DecoratedBox(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(color: Colors.grey, blurRadius: 4, spreadRadius: 3),
          ],
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        child: SizedBox(
          // height: Responsive.isMobile(context)
          //     ? Responsive.heightOfScreen(context) / 2
          //     : Responsive.heightOfScreen(context) / 2,
          width: Responsive.isMobile(context)
              ? Responsive.widthOfScreen(context) * 0.7
              : Responsive.widthOfScreen(context) / 7,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 15),

                Text(
                  mainText,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade900,
                    fontSize: 30,
                  ),
                ),
                SizedBox(height: Responsive.isMobile(context) ? 8 : 0),
                Text(
                  softWrap: true,
                  subText,
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                SizedBox(height: Responsive.isMobile(context) ? 15 : 15),
                Text(
                  text,
                  style: TextStyle(
                    fontWeight: FontWeight.w200,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(height: Responsive.isMobile(context) ? 8 : 0),

                TextButton(
                  style: TextButton.styleFrom(),
                  onPressed: () {},
                  child: Text(
                    'Read more →',
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      decorationThickness: 2,
                      decorationColor: Colors.green.shade900,
                      color: Colors.green.shade900,
                      wordSpacing: 2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

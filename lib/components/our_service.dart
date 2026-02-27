import 'package:crestview_wealth/components/responsive.dart';
import 'package:flutter/material.dart';

class OurService extends StatelessWidget {
  OurService({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Our Services',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green.shade900,
                fontSize: 22,
              ),
            ),

            Text(
              'Your Life is Complex.\n Your Wealth Strategy Should Be Clear',
              style: TextStyle(color: Colors.green.shade900, fontSize: 40),
            ),
            SizedBox(height: 15),
            Wrap(
              children: [
                ourServies(
                  imageUrl: 'clone/icon-1.png',
                  mainText: 'Wealth Planning',
                  subText: 'Strategic financial planning for every life stage',
                  text:
                      ' • Comprehensive Financial Planning \n • Retirement Planning \n • Cash Flow & Budget Management \n • Education Planning \n • Risk Management & Insurance Analysis',
                  lastText:
                      'We help you align your wealth with your life priorities, goals, and responsibilities.',
                  onPressed: () {},
                ),

                ourServies(
                  imageUrl: 'clone/icon-2.png',
                  mainText: 'Investment Management',
                  subText: 'Disciplined, personalized portfolio strategies',
                  text:
                      ' • Custom Portfolio Construction \n • Asset Allocation & Risk Assessment \n • Tax Efficient Investing \n • Ongoing Performance Monitoring \n • Digital Assets & Crypto Investment Advisory',
                  lastText:
                      'We manage your investments with purpose, transparency, and a long term perspective.',
                  onPressed: () {},
                ),

                ourServies(
                  imageUrl: 'clone/icon-2.png',
                  mainText: 'Tax, Estate & Legacy Strategy',
                  subText: 'Preserve your wealth across generations',
                  text:
                      ' • Estate Planning Coordination \n • Trust Strategy \n • Tax Minimization & Planning \n • Charitable Giving & Philanthropy \n • Wealth Transfer & Generational Planning',
                  lastText:
                      'We work closely with your legal and tax advisors to ensure your legacy is built to last.',
                  onPressed: () {},
                ),

                ourServies(
                  imageUrl: 'clone/icon-2.png',
                  mainText: 'Business & Liquidity Planning',
                  subText:
                      'Guidance for entrepreneurs, founders, and major transitions',
                  text:
                      ' • Pre-Liquidity Planning \n • Business Succession Strategy \n • Equity Compensation Planning \n • Real Estate & Concentrated Asset Strategies \n • Exit Planning & Windfall Management',
                  lastText:
                      'We specialize in complex scenarios, helping you turn business success into enduring wealth.',
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ourServies extends StatelessWidget {
  String imageUrl;
  String mainText;
  String subText;
  String text;
  String lastText;
  void Function()? onPressed;

  ourServies({
    super.key,
    required this.imageUrl,
    required this.mainText,
    required this.subText,
    required this.text,
    required this.lastText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(5),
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
              ? Responsive.widthOfScreen(context) * 0.9
              : Responsive.widthOfScreen(context) / 4,
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 15),
              Image.asset(imageUrl, fit: BoxFit.cover),
              // SizedBox(height: Responsive.isMobile(context) ? 5 : 0),
              SizedBox(height: 10),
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
                style: TextStyle(
                  color: Colors.green.shade900,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: Responsive.isMobile(context) ? 8 : 0),
              Text(
                text,
                style: TextStyle(
                  fontWeight: FontWeight.w200,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(height: Responsive.isMobile(context) ? 8 : 0),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  lastText,

                  style: TextStyle(
                    color: Colors.green.shade900,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(),
                onPressed: () {},
                child: Text(
                  'Learn More',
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
    );
  }
}

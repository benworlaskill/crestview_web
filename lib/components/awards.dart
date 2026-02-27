import 'package:crestview_wealth/components/responsive.dart';
import 'package:flutter/material.dart';

class Awards extends StatelessWidget {
  const Awards({super.key});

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
                    'Awards',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.green.shade900,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Recognition, Media & Excellence',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF223B2E),
                      fontSize: 30,
                    ),
                  ),

                  SizedBox(height: 30),

                  Container(
                    color: Colors.grey.withOpacity(0.2),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(height: 50),
                            Text(
                              'Recognized for Excellence.\n Cited for Impact.',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF223B2E),
                                fontSize: 35,
                              ),
                            ),

                            SizedBox(height: 20),

                            Center(
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: Responsive.isMobile(context)
                                      ? 25
                                      : 60,
                                ),
                                child: Text(
                                  'At Crestview Wealth, our commitment to integrity and impact has earned us recognition across leading financial publications and institutions. Explore the honors and headlines that mark our journey.',
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                            ),

                            SizedBox(height: 50),
                          ],
                        ),
                      ),
                    ),
                  ),

                  //
                  SizedBox(height: 30),
                  Center(
                    child: Text(
                      'Industry Recognition',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Colors.green.shade900,
                        fontSize: 25,
                      ),
                    ),
                  ),

                  Wrap(
                    children: [
                      award(
                        imageUrl: 'clone/forbes.png',
                        awardType: 'Forbes Top Financial Advisors',
                        year: '2021, 2022, 2023',
                      ),

                      award(
                        imageUrl: "clone/barron's.png",
                        awardType: 'Barron’s Top Advisory Firms',
                        year: '2020, 2021',
                      ),

                      award(
                        imageUrl: 'clone/cfa.png',
                        awardType: 'Ethics & Transparency Honor',
                        year: 'CFA Institute, 2022',
                      ),

                      award(
                        imageUrl: 'clone/wealthmgmt.png',
                        awardType: 'Best Wealth Planning Firm',
                        year: 'Wealth Management Awards, 2023',
                      ),
                    ],
                  ),

                  //
                  SizedBox(height: 30),
                  Container(
                    color: Colors.grey.withOpacity(0.2),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: Responsive.isMobile(context) ? 25 : 35,
                      ),
                      child: Center(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: 30),
                            Center(
                              child: Text(
                                'In the Press',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Colors.green.shade900,
                                  fontSize: 25,
                                ),
                              ),
                            ),

                            SizedBox(height: 30),
                            //
                            awardss(
                              mainText:
                                  'Crestview Highlights Women in Wealth Management',
                              subText: 'Investment News – June 2025',
                              text:
                                  'Managing Director Elaine Harper shares insights on empowering women leaders in finance and fostering diversity in client advisory roles.',
                            ),

                            awardss(
                              mainText:
                                  'How Crestview Is Guiding Next Gen Wealth Creators',
                              subText: 'Bloomberg Wealth – March 2023',
                              text:
                                  'CEO Marjorie White discusses building multigenerational trust, adapting to economic uncertainty, and leveraging technology in wealth planning.',
                            ),

                            awardss(
                              mainText:
                                  'Crestview Launches Sustainable Investment Platform',
                              subText: 'Reuters – January 2025',
                              text:
                                  'Crestview introduces an ESG-integrated platform to support values-driven investing, catering to socially conscious clients and foundations.',
                            ),

                            awardss(
                              mainText:
                                  'Crestview Ranks Among America’s Top RIA Firms',
                              subText: 'Forbes – July 2022',
                              text:
                                  'Our firm was honored for its personalized service, exceptional client retention, and strong fiduciary practices.',
                            ),

                            awardss(
                              mainText:
                                  "Navigating Uncertainty: Crestview's Approach",
                              subText: 'Financial Times – October 2021',
                              text:
                                  "Crestview's strategic leadership during market downturns and the global pandemic earned acclaim in this feature article.",
                            ),
                            SizedBox(height: 50),
                          ],
                        ),
                      ),
                    ),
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

class award extends StatelessWidget {
  String imageUrl;
  String awardType;
  String year;
  award({
    super.key,
    required this.imageUrl,
    required this.awardType,
    required this.year,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // width: Responsive.isMobile(context)
      //     ? Responsive.widthOfScreen(context)
      //     : Responsive.widthOfScreen(context) / 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            imageUrl,
            fit: BoxFit.cover,
            width: Responsive.isMobile(context)
                ? Responsive.widthOfScreen(context) - 70
                : Responsive.widthOfScreen(context) / 5,
          ),

          Text(
            awardType,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 10),

          Text(year, style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}

class awardss extends StatelessWidget {
  String mainText;
  String subText;
  String text;
  awardss({
    super.key,
    required this.mainText,
    required this.subText,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // width: Responsive.isMobile(context)
      //     ? Responsive.widthOfScreen(context)
      //     : Responsive.widthOfScreen(context) / 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            mainText,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25,
              color: Colors.green.shade900,
            ),
          ),

          Text(
            subText,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 10),

          Text(text, style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}

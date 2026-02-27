import 'package:crestview_wealth/components/responsive.dart';
import 'package:flutter/material.dart';

class StoryUs extends StatelessWidget {
  StoryUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          children: [
            SizedBox(
              width: Responsive.isMobile(context)
                  ? Responsive.widthOfScreen(context)
                  : Responsive.widthOfScreen(context) / 3,
              height: Responsive.isMobile(context)
                  ? Responsive.heightOfScreen(context) / 3
                  : Responsive.heightOfScreen(context) - 70,
              child: Stack(
                // clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: 30,
                    left: 40,
                    child: Responsive.isMobile(context)
                        ? _imageCard(imagePath: "clone/business-man.png")
                        : Image.asset(
                            "clone/business-man.png",
                            fit: BoxFit.cover,
                            width: Responsive.isMobile(context)
                                ? null
                                : Responsive.widthOfScreen(context) / 4,
                          ),
                  ),

                  ?Responsive.isMobile(context)
                      ? Positioned(
                          top: 75,
                          left: 95,

                          child: Responsive.isMobile(context)
                              ? _imageCard(imagePath: "clone/about-1.jpg")
                              : Image.asset(
                                  "clone/about-1.jpg",
                                  fit: BoxFit.cover,
                                  width: Responsive.isMobile(context)
                                      ? null
                                      : Responsive.widthOfScreen(context) / 4,
                                ),
                        )
                      : null,
                ],
              ),
            ),

            SizedBox(
              width: Responsive.isMobile(context)
                  ? Responsive.widthOfScreen(context)
                  : Responsive.widthOfScreen(context) / 2,
              height: Responsive.isMobile(context)
                  ? null
                  : Responsive.heightOfScreen(context) - 70,
              child: Center(
                child: SizedBox(
                  // height: 240,
                  width: Responsive.isMobile(context)
                      ? Responsive.widthOfScreen(context) * 0.85
                      : 450,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      // mainAxisAlignment: MainAxisAlignment.start
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Our Story',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade900,
                            fontSize: 22,
                          ),
                        ),
                        Text(
                          'The Origin of\n Catalyst',
                          style: TextStyle(
                            // fontWeight: FontWeight.w300,
                            color: Colors.green.shade900,
                            fontSize: 40,
                          ),
                        ),

                        Text(
                          'Crestview Wealth was founded on a belief that wealth is not just a numerical measure, it is a reflection of purpose, legacy, and impact. Our founders came together after years of witnessing how underserved affluent individuals and families were by traditional financial institutions that prioritized scale over service, volume over values.\n We envisioned something different: a boutique advisory firm that merges institutional grade sophistication with an nwavering commitment to personal connection.Crestview Wealth was born from this mission to serve those who lead, build, and steward wealth with clarity and intention',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _imageCard({required String imagePath, bool showText = false}) {
    return Container(
      width: 260,
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: showText
          ? Align(
              alignment: Alignment.bottomLeft,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                color: Colors.green.withOpacity(0.75),
                child: const Text(
                  'About Us',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          : null,
    );
  }
}

class Journey extends StatelessWidget {
  const Journey({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.withOpacity(0.1),
      // width: double.infinity,
      child: Center(
        child: SizedBox(
          width: 700,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 50),
              Text(
                'Our Journey',
                style: TextStyle(
                  color: Colors.green.shade900,
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                ),
              ),
              // text dummy
              builds(
                context,
                Icons.circle,
                '2015',
                'Founders leave legacy firms to create a client-first vision.',
              ),
              SizedBox(height: 30),
              builds(
                context,
                Icons.circle,
                '2016',
                'Crestview Wealth launches with core high net-worth clients.',
              ),
              SizedBox(height: 30),
              builds(
                context,
                Icons.circle,
                '2018',
                'Services expanded to include Business & Liquidity Planning and Tax Strategy.',
              ),
              SizedBox(height: 30),
              builds(
                context,
                Icons.circle,
                '2020',
                'Tech-driven tools and crypto investment guidance introduced.',
              ),
              SizedBox(height: 30),
              builds(
                context,
                Icons.circle,
                '2021',
                'New offices open to serve clients across multiple U.S. states.',
              ),
              SizedBox(height: 30),
              builds(
                context,
                Icons.circle,
                "2024",
                "Surpassed \$600M in assets while preserving boutique service model.",
              ),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget builds(BuildContext context, icon, String mainText, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.isMobile(context) ? 25 : 0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.green, size: 25),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  mainText,
                  style: TextStyle(color: Colors.green.shade900, fontSize: 20),
                ),
                SizedBox(height: 20),
                Text(
                  text,
                  maxLines: 3,
                  softWrap: true,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Mission extends StatelessWidget {
  const Mission({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          children: [
            SizedBox(
              width: Responsive.isMobile(context)
                  ? Responsive.widthOfScreen(context)
                  : Responsive.widthOfScreen(context) / 3,
              height: Responsive.isMobile(context)
                  ? Responsive.heightOfScreen(context) / 3
                  : Responsive.heightOfScreen(context) - 70,
              child: Stack(
                // clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: 30,
                    left: 40,
                    child: Responsive.isMobile(context)
                        ? _imageCard(imagePath: "clone/business-man.png")
                        : Image.asset(
                            "clone/business-man.png",
                            fit: BoxFit.cover,
                            width: Responsive.isMobile(context)
                                ? null
                                : Responsive.widthOfScreen(context) / 4,
                          ),
                  ),

                  ?Responsive.isMobile(context)
                      ? Positioned(
                          top: 75,
                          left: 95,

                          child: Responsive.isMobile(context)
                              ? _imageCard(imagePath: "clone/about-1.jpg")
                              : Image.asset(
                                  "clone/about-1.jpg",
                                  fit: BoxFit.cover,
                                  width: Responsive.isMobile(context)
                                      ? null
                                      : Responsive.widthOfScreen(context) / 4,
                                ),
                        )
                      : null,
                ],
              ),
            ),

            SizedBox(
              width: Responsive.isMobile(context)
                  ? Responsive.widthOfScreen(context)
                  : Responsive.widthOfScreen(context) / 2,
              height: Responsive.isMobile(context)
                  ? null
                  : Responsive.heightOfScreen(context) - 70,
              child: Center(
                child: SizedBox(
                  // height: 240,
                  width: Responsive.isMobile(context)
                      ? Responsive.widthOfScreen(context) * 0.85
                      : 450,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      // mainAxisAlignment: MainAxisAlignment.start
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Our Mission',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade900,
                            fontSize: 22,
                          ),
                        ),
                        Text(
                          'Leading with Purpose. Planning with Insight.Delivering with Integrity.',
                          style: TextStyle(
                            // fontWeight: FontWeight.w300,
                            color: Colors.green.shade900,
                            fontSize: 40,
                          ),
                        ),

                        Text(
                          'To empower successful individuals, families, and business owners to grow, protect, and enjoy their wealth with confidence while building a legacy rooted in purpose. \n \n We do this by delivering: \n • Thoughtful, customized financial planning \n • Independent and objective advice \n • A multi-disciplinary approach to complex financial lives \n • A client-first culture, always free of commission-based bias',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _imageCard({required String imagePath, bool showText = false}) {
    return Container(
      width: 260,
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: showText
          ? Align(
              alignment: Alignment.bottomLeft,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                color: Colors.green.withOpacity(0.75),
                child: const Text(
                  'About Us',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          : null,
    );
  }
}

class CoreValues extends StatelessWidget {
  CoreValues({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      //mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          children: [
            SizedBox(
              width: Responsive.isMobile(context)
                  ? Responsive.widthOfScreen(context)
                  : Responsive.widthOfScreen(context) / 3,
              height: Responsive.isMobile(context)
                  ? Responsive.heightOfScreen(context) / 2
                  : Responsive.heightOfScreen(context) * 0.8,
              child: Responsive.isMobile(context)
                  ? _imageCard(imagePath: "clone/core.webp")
                  : Image.asset(
                      "clone/core.webp",
                      fit: BoxFit.contain,
                      width: Responsive.isMobile(context)
                          ? null
                          : Responsive.widthOfScreen(context) / 7,
                    ),
            ),

            SizedBox(
              width: Responsive.isMobile(context)
                  ? Responsive.widthOfScreen(context)
                  : Responsive.widthOfScreen(context) / 2,
              height: Responsive.isMobile(context)
                  ? null
                  : Responsive.heightOfScreen(context) - 70,
              child: Center(
                child: SizedBox(
                  // height: 240,
                  width: Responsive.isMobile(context)
                      ? Responsive.widthOfScreen(context) * 0.85
                      : 500,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      // mainAxisAlignment: MainAxisAlignment.start
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Our Core Values',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade900,
                            fontSize: 25,
                          ),
                        ),

                        SizedBox(height: 25),
                        DoCloumn(
                          mainText: 'Clarity',
                          text:
                              'We break down complexity to bring confidence. Our financial advice is always transparent, jargon-free, and easy to understand.',
                        ),
                        SizedBox(height: 25),
                        DoCloumn(
                          mainText: 'Integrity',
                          text:
                              'We uphold the highest ethical standards. Every decision is made with your best interest in mind, no hidden agendas.',
                        ),
                        SizedBox(height: 25),
                        DoCloumn(
                          mainText: 'Partnership',
                          text:
                              'We listen, learn, and collaborate closely with you. Your story, goals, and values shape everything we do.',
                        ),
                        SizedBox(height: 25),
                        DoCloumn(
                          mainText: 'Stewardship',
                          text:
                              'We help manage not just wealth, but the responsibilities and opportunities that come with it — with care and accountability.',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _imageCard({required String imagePath, bool showText = false}) {
    return Container(
      width: 200,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class DoCloumn extends StatelessWidget {
  String mainText;
  String text;
  DoCloumn({super.key, required this.mainText, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          mainText,
          style: TextStyle(
            color: Color(0xFF223B2E),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(text, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }
}

// for app icon find here

// find here

class Finishing extends StatelessWidget {
  const Finishing({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          children: [
            SizedBox(
              width: Responsive.isMobile(context)
                  ? Responsive.widthOfScreen(context)
                  : Responsive.widthOfScreen(context) / 3,
              height: Responsive.isMobile(context)
                  ? Responsive.heightOfScreen(context) / 2
                  : Responsive.heightOfScreen(context) * 0.8,
              child: Responsive.isMobile(context)
                  ? _imageCard(imagePath: "clone/crest2.png")
                  : Image.asset(
                      "clone/crest2.png",
                      fit: BoxFit.contain,
                      width: Responsive.isMobile(context)
                          ? null
                          : Responsive.widthOfScreen(context) / 7,
                    ),
            ),

            SizedBox(
              width: Responsive.isMobile(context)
                  ? Responsive.widthOfScreen(context)
                  : Responsive.widthOfScreen(context) / 2,
              height: Responsive.isMobile(context)
                  ? null
                  : Responsive.heightOfScreen(context) - 70,
              child: Center(
                child: SizedBox(
                  // height: 240,
                  width: Responsive.isMobile(context)
                      ? Responsive.widthOfScreen(context) * 0.85
                      : 450,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      // mainAxisAlignment: MainAxisAlignment.start
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Why Crestview Wealth?',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade900,
                            fontSize: 22,
                          ),
                        ),
                        Text(
                          'Not Just Advisors\n Architects of Purposeful Wealth.',
                          style: TextStyle(
                            // fontWeight: FontWeight.w300,
                            color: Colors.green.shade900,
                            fontSize: 40,
                          ),
                        ),

                        Text(
                          'Because your wealth deserves more than algorithms and check the box planning. It deserves vision, accountability, and a dedicated team that understands the true weight and opportunity of financial success.',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        Text(
                          'Welcome to Crestview Wealth, where your wealth finds purpose.',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _imageCard({required String imagePath, bool showText = false}) {
    return Container(
      width: 200,
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

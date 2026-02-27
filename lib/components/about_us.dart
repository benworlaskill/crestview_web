import 'package:crestview_wealth/components/our_service.dart';
import 'package:crestview_wealth/components/responsive.dart';
import 'package:crestview_wealth/pages/our_story_page.dart';
import 'package:flutter/material.dart';

class AboutUs extends StatelessWidget {
  AboutUs({super.key});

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
                        ? _imageCard(imagePath: "clone/about-us2.png")
                        : Image.asset(
                            "clone/about-us2.png",
                            fit: BoxFit.cover,
                            width: Responsive.isMobile(context)
                                ? null
                                : Responsive.widthOfScreen(context) / 4,
                          ),
                  ),

                  Positioned(
                    top: 75,
                    left: 95,

                    child: Responsive.isMobile(context)
                        ? _imageCard(imagePath: "clone/about-us2.png")
                        : Image.asset(
                            "clone/about-us2.png",
                            fit: BoxFit.cover,
                            width: Responsive.isMobile(context)
                                ? null
                                : Responsive.widthOfScreen(context) / 4,
                          ),
                  ),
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
                          'About Us',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade900,
                            fontSize: 22,
                          ),
                        ),
                        Text(
                          'Rooted in Trust.\n Driven by Purpose',
                          style: TextStyle(
                            // fontWeight: FontWeight.w300,
                            color: Colors.green.shade900,
                            fontSize: 40,
                          ),
                        ),

                        Text(
                          'At Crestview Wealth, we believe that exceptional financial advice begins with genuine relationships. We are an independent, fiduciary wealth management firm built to serve discerning individuals and families who value clarity, discretion, and long term perspective.\n Founded with a vision to elevate the wealth management experience, we offer sophisticated guidance grounded in integrity, transparency, and a deep understanding of your unique goals.',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        TextButton(
                          style: TextButton.styleFrom(),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OurStoryPage(),
                              ),
                            );
                          },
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

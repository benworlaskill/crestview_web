import 'package:crestview_wealth/components/responsive.dart';
import 'package:flutter/material.dart';

class WhoWeServe extends StatelessWidget {
  WhoWeServe({super.key});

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
                  ? Responsive.heightOfScreen(context) / 1
                  : Responsive.heightOfScreen(context) * 0.8,
              child: Responsive.isMobile(context)
                  ? _imageCard(imagePath: "clone/business-man.png")
                  : Image.asset(
                      "clone/business-man.png",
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
                          'Who We Serve',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade900,
                            fontSize: 22,
                          ),
                        ),
                        Text(
                          'Trusted By Those\n Who Lead, Build,\n and Inspire. ',
                          style: TextStyle(
                            // fontWeight: FontWeight.w300,
                            color: Colors.green.shade900,
                            fontSize: 40,
                          ),
                        ),

                        Text(
                          "At Capital Crest, we work with clients who understand that wealth is more than numbers, it's a responsibility, a legacy, and a tool for impact. Our expertise spans generations, industries, and life stages but our commitment remains the same: helping you move forward with clarity and purpose.",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        Text(
                          'Who We Partner With:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade900,
                            fontSize: 22,
                          ),
                        ),

                        Text(
                          ' • Entrepreneurs & Business Owners \n • Senior Executives & Professionals \n • Multigenerational Families \n • Women in Transition (divorce, widowhood, inheritance) \n • Next Generation Wealth Stewards \n • Philanthropic & Impact Driven Investors',
                          style: TextStyle(
                            fontWeight: FontWeight.w200,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(height: 25),
                        GridView(
                          shrinkWrap: true,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 0.0,
                                crossAxisSpacing: 0,
                                childAspectRatio: Responsive.isMobile(context)
                                    ? 2.2
                                    : 3.0,
                              ),
                          children: [
                            DoCloumn(
                              icons: Icons.person,
                              number: '312',
                              text: 'Families Advised',
                            ),
                            DoCloumn(
                              icons: Icons.groups_outlined,
                              number: '95',
                              text: 'Years of Combined Advisory Experience',
                            ),
                            DoCloumn(
                              icons: Icons.check,
                              number: '145',
                              text: 'Business Owners Transitioned',
                            ),
                            DoCloumn(
                              icons: Icons.directions_run,
                              number: '20',
                              text: 'States Served Across the U.S.',
                            ),
                          ],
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

class DoCloumn extends StatelessWidget {
  IconData icons;
  String number;
  String text;
  DoCloumn({
    super.key,
    required this.icons,
    required this.number,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icons, color: Colors.green, size: 16),
            Text(
              '$number+',
              style: TextStyle(color: Colors.green, fontSize: 16),
            ),
          ],
        ),
        Text(text, style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}

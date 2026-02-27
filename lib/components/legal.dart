import 'package:crestview_wealth/components/responsive.dart';
import 'package:flutter/material.dart';

class Legal extends StatelessWidget {
  Legal({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30),
            Text(
              'Legal & Compliance',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green.shade900,
                fontSize: 22,
              ),
            ),

            Text(
              'Transparency, Accountability, Trust',
              style: TextStyle(
                color: Colors.green.shade900,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 40),
            Text(
              'Crestview Wealth is a SEC registered investment adviser. We do not imply SEC endorsment by use of term.\n we are a member of FINRA and we have icluded a link to the complince with FINRA Rule 2210',
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 40),

            SizedBox(
              width: Responsive.isMobile(context)
                  ? Responsive.widthOfScreen(context)
                  : Responsive.widthOfScreen(context) / 2,
              child: Padding(
                padding: const EdgeInsets.only(right: 20),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.start,
                  children: [
                    Image.asset('clone/CFP.png', height: 100, width: 100),
                    SizedBox(width: 20),
                    Image.asset('clone/chfc.png', height: 100, width: 100),
                    SizedBox(width: 20),
                    Image.asset('clone/napfa.png', height: 100, width: 100),
                  ],
                ),
              ),
            ),

            SizedBox(height: 40),

            //
            SizedBox(
              width: Responsive.isMobile(context)
                  ? Responsive.widthOfScreen(context)
                  : Responsive.widthOfScreen(context) / 2,
              child: Padding(
                padding: const EdgeInsets.only(right: 25),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    legalS(mainText: 'Legal Disclosures', onPressed: () {}),

                    legalS(mainText: 'Terms of Use', onPressed: () {}),

                    legalS(mainText: 'Privacy Policy', onPressed: () {}),

                    legalS(mainText: 'Regulatory  Notices', onPressed: () {}),

                    legalS(mainText: 'Cookie Policy', onPressed: () {}),

                    legalS(mainText: 'form ADV part 2A', onPressed: () {}),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),
            Text(
              'Legal Disclosures',
              style: TextStyle(
                color: Colors.green.shade900,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Crestviw Wealth is a registered investment advisory firm headquartered in Texas. We are compliant with applicable\n federal and state regulations governing investment advisors. Registration with SEC or any state authority does not imply a certain level of skill or training.',
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 20),

            Text(
              'Advisory Services are offered through Crestview Wealth , a Registered investment advisor. Brokage services\n provided through custodia partners and third party institutions. All investment strategies involve risk, including the potential loss of principal.',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

//

class legalS extends StatelessWidget {
  String mainText;
  void Function()? onPressed;
  legalS({super.key, required this.mainText, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green.shade900,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
      onPressed: onPressed,
      child: Text(
        softWrap: true,
        mainText,
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
      ),
    );
  }
}

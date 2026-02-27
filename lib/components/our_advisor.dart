import 'package:crestview_wealth/components/responsive.dart';
import 'package:crestview_wealth/pages/home_page.dart';
import 'package:flutter/material.dart';

class OurAdvisor extends StatelessWidget {
  OurAdvisor({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Meet Our Advisors',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(width: 15),
            Text(
              'Our Professional Consulting Team',
              style: TextStyle(color: Colors.green.shade900, fontSize: 40),
            ),
            SizedBox(height: 10),
            Wrap(
              children: [
                OurServices(
                  imageUrl: "clone/team-1.jpg",
                  name: "Donald John",
                  position: "Founder & CEO",
                ),
                OurServices(
                  imageUrl: "clone/team-2.jpg",
                  name: "Adam Phillips",
                  position: "Heads Accounts Officer",
                ),

                OurServices(
                  imageUrl: "clone/team-3.jpg",
                  name: "Gregory Stone Olsen",
                  position: "Chief Financial Officer",
                ),

                OurServices(
                  imageUrl: "clone/team-4.jpg",
                  name: "James Allen",
                  position: "Chief Operations Officer",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class OurServices extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String position;

  const OurServices({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.position,
  });

  @override
  Widget build(BuildContext context) {
    final cardWidth = Responsive.isMobile(context)
        ? Responsive.widthOfScreen(context) * 0.9
        : Responsive.widthOfScreen(context) / 4;

    return Padding(
      padding: const EdgeInsets.all(5),
      child: SizedBox(
        width: cardWidth,
        height: 380, // 👈 taller card
        child: Stack(
          children: [
            /// Image fills entire card
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(imageUrl, fit: BoxFit.cover),
              ),
            ),

            /// Bottom overlay box
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Container(
                  width: cardWidth * 0.85, // 👈 less wide
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.88),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(position),
                      const SizedBox(height: 8),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: const [
                          Icon(Icons.facebook_rounded),
                          Icon(Icons.share),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

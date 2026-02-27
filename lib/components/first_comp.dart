import 'package:crestview_wealth/components/responsive.dart';
import 'package:crestview_wealth/model/carousel_model.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class FirstComp extends StatelessWidget {
  FirstComp({super.key});

  List<CarouselModel> models = [
    CarouselModel(
      'clone/carousel-1.jpg',
      "More Than Advisors\n Your Lifelong Partners.",
      "Our clients see us not just as planners, but as confidants through every chapter of their financial journey. We take time to understand your life beyond the balance sheet, so that our strategies reflect what truly matters to you",
    ),

    CarouselModel(
      'clone/carousel-2.jpg',
      "Clarity In Complexity\n Confidence In Every Step.",
      "Your finanlife dosen't need to be complicated. We simplify decision making with data driven insights, clear communication, and a plan that evolves with you\n\n 'Wealth is not just what you preserve, protect, and pass on with purpose'.  ",
    ),
    CarouselModel(
      'clone/carousel-3.jpg',
      "Your Financial Legacy,\n Thoughfully Navigated.",
      "At Crestview Wealth, we partner with individuals, families, and business leaders to build enduring wealth strategies that reflect your values, goals, and lifestyle. As a fully independent, fiduciary firm, we provide objective guidance rooted in transparency, trust, and deep expertise",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Responsive.isMobile(context)
          ? Responsive.heightOfScreen(context) * 0.35
          : Responsive.heightOfScreen(context) * 0.8,
      child: CarouselSlider.builder(
        itemCount: models.length,
        itemBuilder: (context, index, _) {
          final model = models[index];
          return Stack(
            fit: StackFit.expand,
            children: [
              Opacity(
                opacity: 0.5,
                child: Image.asset(model.imageUrl, fit: BoxFit.cover),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.mainText,
                      style: TextStyle(
                        fontSize: Responsive.isMobile(context) ? 20 : 50,
                        fontWeight: FontWeight.bold,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      model.text,
                      style: TextStyle(
                        fontSize: Responsive.isMobile(context) ? 12 : 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white60,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
        options: CarouselOptions(
          height: double.infinity,
          viewportFraction: 1,
          autoPlay: true,
          autoPlayInterval: const Duration(seconds: 3),
        ),
      ),
    );
  }
}

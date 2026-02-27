import 'package:carousel_slider/carousel_slider.dart';
import 'package:crestview_wealth/jobPost/pages_careers.dart';
import 'package:crestview_wealth/components/responsive.dart';
import 'package:crestview_wealth/jobPost/pages_careers2.dart';
import 'package:crestview_wealth/jobPost/pages_careers3.dart';
import 'package:crestview_wealth/jobPost/pages_careers4.dart';
import 'package:flutter/material.dart';

class CareerComp extends StatelessWidget {
  CareerComp({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 15),
        Container(
          color: Color(0xFF223B2E),
          width: Responsive.widthOfScreen(context),
          height: Responsive.isMobile(context)
              ? Responsive.heightOfScreen(context) / 3
              : Responsive.heightOfScreen(context) / 4,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Careers at Crestview Wealth',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 40,
                    color: Colors.white,
                  ),
                ),

                Text(
                  "Join a culture that values integrity, innovation, and personal growth. Together, we help clients build the financial futures they deserve and we invest just as deeply in our people.",
                  style: TextStyle(color: Colors.white54, fontSize: 16),
                ),
              ],
            ),
          ),
        ),

        SizedBox(height: 30),

        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.isMobile(context) ? 25 : 0,
          ),
          child: Column(
            children: [
              Wrap(
                children: [
                  OURCareeer(
                    mainText: 'Our Values',
                    subText:
                        'At Crestview Wealth, our values form the foundation of every relationship. We believe in accountability, transparency, and relentless pursuit of excellence. We measure success not just by returns, but by the confidence we instill in our clients and the trust we uphold.',
                    text:
                        'Every member of our team from advisors to analysts plays a role in building something bigger: a community grounded in ethics, innovation, and genuine care.',
                  ),

                  SizedBox(height: 30),

                  OURCareeer(
                    mainText: 'Our Mission',
                    subText:
                        'Our mission is to elevate the wealth experience through strategic insight, disciplined investing, and personal connection. We empower our clients to achieve meaningful outcomes, and we empower our employees to lead with vision and heart.',
                    text:
                        'When you join Crestview Wealth, you join a network of forward thinkers dedicated to improving lives one financial decision at a time.',
                  ),
                ],
              ),
              SizedBox(height: 40),

              SizedBox(
                width: Responsive.isMobile(context)
                    ? Responsive.widthOfScreen(context)
                    : Responsive.widthOfScreen(context) / 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Join the Team',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF223B2E),
                        fontSize: 25,
                      ),
                    ),
                    SizedBox(height: 20),

                    Text(
                      'Explore opportunities to grow with us and make an impact in an environment that values expertise, collaboration, and integrity.',
                      style: TextStyle(fontSize: 14),
                    ),

                    ApplyPage(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PagesCareers(),
                          ),
                        );
                      },
                      text:
                          'Remote Assistant to the CFO & Head Accounts Officer',
                    ),

                    ApplyPage(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PagesCareers2(),
                          ),
                        );
                      },
                      text: 'Remote Data Entry Specialist',
                    ),

                    ApplyPage(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PagesCareers3(),
                          ),
                        );
                      },
                      text: 'Remote Customer Representative',
                    ),

                    ApplyPage(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PagesCareers4(),
                          ),
                        );
                      },
                      text: 'Online Marketing Specialist',
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30),

              Text(
                'Employee Experiences at Capital Crest',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 40,
                  color: Color(0xFF223B2E),
                ),
              ),

              Text(
                'Our employees have chosen to keep their photos private. Here’s what they had to say about being part of our team:',
              ),

              SizedBox(height: 25),

              SizedBox(
                width: Responsive.isMobile(context)
                    ? Responsive.widthOfScreen(context)
                    : Responsive.widthOfScreen(context) / 3,
                child: CarouselSlider.builder(
                  itemCount: words.length,
                  itemBuilder: (context, index, ind) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          words[index].mainText,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontSize: 16,
                          ),
                        ),

                        Text(
                          words[index].role,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF223B2E),
                            fontSize: 16,
                          ),
                        ),
                      ],
                    );
                  },
                  options: CarouselOptions(
                    viewportFraction: 1,
                    autoPlay: true,
                    autoPlayAnimationDuration: Duration(seconds: 3),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

//button to apply page

class ApplyPage extends StatelessWidget {
  String text;
  void Function()? onPressed;
  ApplyPage({required this.onPressed, required this.text});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Color(0xFF223B2E),
          fontSize: 20,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}

//

class OURCareeer extends StatelessWidget {
  String mainText;
  String subText;
  String text;

  OURCareeer({
    super.key,
    required this.mainText,
    required this.subText,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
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
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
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

                SizedBox(height: Responsive.isMobile(context) ? 15 : 20),
                Text(
                  softWrap: true,
                  subText,
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                SizedBox(height: Responsive.isMobile(context) ? 10 : 15),
                Text(
                  text,
                  style: TextStyle(
                    fontWeight: FontWeight.w200,
                    // overflow: TextOverflow.ellipsis,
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

class EmployeesWord {
  String mainText;
  String role;
  EmployeesWord({required this.mainText, required this.role});
}

List<EmployeesWord> words = [
  EmployeesWord(
    mainText:
        '“Integrity and teamwork define the culture. Everyone works toward making the client experience exceptional.”',
    role: '-Financial Planning Assistant',
  ),

  EmployeesWord(
    mainText:
        '“Ive never worked somewhere so organized and forward-thinking. The focus on technology and communication is unmatched.”',
    role: '-Remote Data Specialist',
  ),

  EmployeesWord(
    mainText:
        'Crestview genuinely cares. They invest in our development and respect work-life balance.”',
    role: '-Marketing Coordinator',
  ),

  EmployeesWord(
    mainText:
        '“Working remotely with Crestview Private Wealth has been both empowering and rewarding. The leadership genuinely values your growth.”',
    role: '-Remote Operations Analyst',
  ),

  EmployeesWord(
    mainText:
        '“The mentorship and structure at Crestview Private Wealth made it easy to adapt and excel. You feel connected, even from home.”',
    role: '-Client Services Associate',
  ),
];

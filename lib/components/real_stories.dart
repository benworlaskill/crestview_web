import 'package:crestview_wealth/components/responsive.dart';
import 'package:crestview_wealth/model/stories.dart';
import 'package:flutter/material.dart';

class RealStories extends StatefulWidget {
  RealStories({super.key});

  @override
  State<RealStories> createState() => _RealStoriesState();
}

class _RealStoriesState extends State<RealStories> {
  List<Stories> story = [
    Stories(
      imageData: 'clone/jonathan-lee.png',
      text:
          'Crestview Wealth helped us turn a liquidity event into a legacy. Their clarity and guidance were second to none.',
      name: 'Jonathan Lee',
      company: 'Co-Founder, Alta BioTech',
    ),

    Stories(
      imageData: 'clone/cfam.png',
      text:
          'As a family navigating multigenerational wealth, Capital Crest brought us peace of mind, structure, and real vision.',
      name: 'The Whitmore Family',
      company: 'Charleston, SC',
    ),

    Stories(
      imageData: 'clone/chandler.png',
      text:
          'Their approach is modern, yet deeply personal. I trust Crestview Wealth more than any firm I’ve worked with in 30 years.',
      name: 'Marie Chandler',
      company: 'Former VP, JPMorgan Chase',
    ),

    Stories(
      imageData: 'clone/dante.png',
      text:
          'They didn’t just manage my portfolio, they educated me, empowered me, and helped me align my wealth with my values',
      name: 'Dante Cruz',
      company: 'Film Producer & Philanthropist',
    ),

    Stories(
      imageData: 'clone/nwosu.png',
      text:
          "I've referred three fellow founders to Crestview Wealth. We all had the same experience: white-glove service with real depth",
      name: 'Lara Nwosu',
      company: 'CEO, Nuralink Systems',
    ),

    Stories(
      imageData: 'clone/wu.png',
      text:
          'What impressed me most was their discretion, emotional intelligence, and deep understanding of complex compensation.',
      name: 'Eric Wu',
      company: 'Lead Counsel, Apex Software Group',
    ),

    Stories(
      imageData: 'clone/fields.png',
      text:
          'Their estate planning coordination was a game-changer. I feel like my children and grandchildren are truly protected.',
      name: 'Janet and Marcus Fields',
      company: 'Multi generational Family Clients',
    ),

    Stories(
      imageData: 'clone/amelia.png',
      text:
          'After my divorce, Crestview Wealth helped me rebuild with strength and vision. I now feel in control of my financial future.',
      name: 'Amelia Bright',
      company: 'Executive Coach & Author',
    ),

    Stories(
      imageData: 'clone/devon.png',
      text:
          "We chose Crestview Wealth because they're not chasing trends, they're building strategies that last.",
      name: 'Devon Financial Group',
      company: 'trategic Business Client',
    ),

    Stories(
      imageData: 'clone/patel.png',
      text:
          'Their crypto advisory made me feel informed, not intimidated. They treat digital assets like a serious asset class with balance.',
      name: 'Noah Patel',
      company: 'Tech Angel Investor',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.isMobile(context) ? 25 : 100,
      ),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Client Voices',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green.shade900,
                fontSize: 22,
              ),
            ),
            Text(
              'Real Stories.\n Real Impact.',
              style: TextStyle(
                // fontWeight: FontWeight.w300,
                color: Colors.green.shade900,
                fontSize: 40,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Container(
                height: 250,
                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,

                  ///,
                  itemCount: story.length,
                  itemBuilder: (context, index) {
                    final stories = story[index];
                    return SizedBox(
                      width: Responsive.isMobile(context)
                          ? Responsive.widthOfScreen(context)
                          : Responsive.widthOfScreen(context) / 4,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: AssetImage(stories.imageData),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              stories.text,
                              softWrap: true,
                              maxLines: 3,
                            ),
                          ),
                          Text(
                            stories.name,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.green,
                              decorationThickness: 2,
                            ),
                          ),
                          Text(
                            stories.company,
                            style: TextStyle(
                              fontWeight: FontWeight.w200,
                              color: Colors.black.withOpacity(0.2),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

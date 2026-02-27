import 'package:crestview_wealth/components/app_footer.dart';
import 'package:crestview_wealth/components/responsive.dart';
import 'package:flutter/material.dart';

class Serve extends StatelessWidget {
  Serve({super.key});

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
                    'Who We Serve',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF223B2E),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Financial journeys, transformed.',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF223B2E),
                      fontSize: 25,
                    ),
                  ),

                  SizedBox(height: 35),

                  Serving(
                    mainText:
                        'The Legacy Builder, David & Angela Morrison, Business Owners',
                    subText:
                        "${"After selling our family business of 30 years for \$22 million, we were overwhelmed by the financial complexity and emotional weight of transitioning from entrepreneurs to wealth stewards. Catalyst Investment helped us map out an integrated strategy tax-efficient, investment-savvy, and multi-generational. Today, we’re not just investing in markets, we’re investing in our children’s future."}",
                    text:
                        ' Business sale planning, wealth transfer, estate structuring, tax mitigation, philanthropic strategy',
                    keys: 'Key Needs:',
                  ),

                  SizedBox(height: 30),

                  Serving(
                    mainText: 'The Emerging Leader -Jordan A., Tech Executive',
                    subText:
                        "${"Crestview Wealth created a flexible roadmap for my \$3.5M equity comp, crypto portfolio, and long-term wealth plan. I feel powerful knowing my finances are working as hard as I am."}",
                    text:
                        ' Equity comp, crypto portfolio, alternative assets, long-term wealth growth',
                    keys: 'Key Needs:',
                  ),

                  SizedBox(height: 30),

                  Serving(
                    mainText:
                        'The Multi-Generational Family - The Abiola Family',
                    subText:
                        "${"With properties and businesses across 4 countries, we needed unified guidance. Crestview Wealth helped us set up family trusts, real estate management, and philanthropic arms that involve our three children and five grandchildren."}",
                    text:
                        ' Legacy education, global trust setup, philanthropy, generational investment planning',
                    keys: 'Key Needs:',
                  ),

                  SizedBox(height: 30),

                  Serving(
                    mainText:
                        "The High-Growth Entrepreneur - Natasha M., Startup Founder",
                    subText:
                        "${"After securing Series B at \$28M valuation, Crestview Wealth gave me a personal CFO. They managed my liquidity strategy and integrated my personal portfolio into the growth path of my company."}",
                    text:
                        "  Liquidity planning, startup exit, founder's equity, tax optimization",
                    keys: 'Key Needs:',
                  ),

                  SizedBox(height: 30),

                  Serving(
                    mainText:
                        'The Retired Strategist – Michael R., Former C-Suite Executive',
                    subText:
                        "${"Retiring with \$10M in stock options and investments was both empowering and scary. Crestview Wealth helped me build tax-smart retirement income streams and real estate holdings that keep generating value."}",
                    text:
                        ' Income planning, asset rebalancing, healthcare planning, estate simplicity',
                    keys: 'Key Needs:',
                  ),

                  SizedBox(height: 30),

                  Serving(
                    mainText:
                        'The Global Citizen – Sofia & Karim L., Cross-Border Professionals',
                    subText:
                        "${"We had investments in Dubai, London, and Lagos, and Crestview Wealth handled tax reporting, FX risks, and multi jurisdiction trusts. They've become our international anchor."}",
                    text:
                        ' Global tax, currency hedging, international assets, offshore trust compliance',
                    keys: 'Key Needs:',
                  ),

                  SizedBox(height: 30),

                  Serving(
                    mainText:
                        'The Specialist Professional – Dr. Vanessa M., Surgeon',
                    subText:
                        "${"With my demanding schedule, I needed someone who could handle my finances proactively. Crestview Wealth managed my \$1.8M investment portfolio and helped me acquire a second practice location with tax-advantaged financing."}",
                    text:
                        ' Passive income, medical practice expansion, insurance planning',
                    keys: 'Key Needs:',
                  ),

                  SizedBox(height: 30),

                  Serving(
                    mainText: 'The Innovator - Mark C., Angel Investor',
                    subText:
                        "${"I transitioned from tech founder to angel investor with over 50 portfolio companies. Crestview Wealth structured my holding entities and built a cash flow model that lets me focus on ventures, not volatility."}",
                    text:
                        ' Venture planning, entity structure, liquidity strategy, tax deferral',
                    keys: 'Key Needs:',
                  ),

                  SizedBox(height: 30),

                  Serving(
                    mainText:
                        'The Creative Professional - Alejandro S., Film Producer',
                    subText:
                        "${"My income fluctuates wildly, but Crestview Wealth made my finances feel consistent. They built reserves, passive cash flow, and an investment strategy I trust during my off-seasons."}",
                    text:
                        ' Income smoothing, licensing revenue, passive investing, IP protection',
                    keys: 'Key Needs:',
                  ),

                  SizedBox(height: 30),

                  Serving(
                    mainText:
                        'The Purposeful Givers - Jamal & Keira T., Impact Investors',
                    subText:
                        "${"With \$6M in combined assets and a shared passion for social change, Crestview Wealth helped us launch a donor-advised fund and align our investments with ESG principles. It's wealth with purpose."}",
                    text:
                        ' ESG investing, charitable planning, fund setup, legacy alignment',
                    keys: 'Key Needs:',
                  ),
                  SizedBox(height: 30),

                  Serving(
                    mainText:
                        'The Asset Manager - Carlos M., Commercial Real Estate Owner',
                    subText:
                        "${"Managing 18 properties was becoming a full-time job. Crestview Wealth introduced property managers, tax deferral strategies, and portfolio modeling that saved me over \$600K in taxes last year alone."}",
                    text:
                        ' 1031 exchanges, REIT strategies, asset protection, succession',
                    keys: 'Key Needs:',
                  ),
                  SizedBox(height: 30),

                  Serving(
                    mainText: 'The Family Office Founders - The Nguyens',
                    subText:
                        "${"With our portfolio growing past \$25M, we needed more structure. Crestview Wealth helped us create a lightweight family office, hire legal counsel, and implement a governance framework that preserves our family's mission."}",
                    text:
                        ' Private office setup, multi-generational planning, reporting systems',
                    keys: 'Key Needs:',
                  ),
                  SizedBox(height: 30),

                  Serving(
                    mainText: 'The Pro Athlete - Mason T., Basketball Player',
                    subText:
                        "${"At 27, I had a \$20M contract but no financial plan. Crestview Wealth created a multi-phase strategy with longevity in mind, real estate, private equity, and media brand development."}",
                    text:
                        ' Lifestyle planning, brand building, alternative investing, cash flow strategy',
                    keys: 'Key Needs:',
                  ),

                  SizedBox(height: 30),

                  Serving(
                    mainText: 'The Foundation Leader - Hope Forward Foundation',
                    subText:
                        "${"We needed institutional-level strategy for our \50M endowment. Crestview Wealth advisors brought in policy design, investment oversight, and a framework to scale our impact without sacrificing stability."}",
                    text:
                        ' Endowment planning, policy statements, oversight & compliance',
                    keys: 'Key Needs:',
                  ),

                  SizedBox(height: 30),

                  Serving(
                    mainText:
                        'The Remote Achievers - Chinedu & Lara O., Digital Nomads',
                    subText:
                        "${"We live in Bali, bank in the U.S., earn from clients in 4 countries. Crestview Wealth built a mobile, low-tax investment plan that lets us live freely — and invest wisely."}",
                    text:
                        ' Endowment planning, policy statements, oversight & compliance',
                    keys: 'Key Needs:',
                  ),

                  SizedBox(height: 30),

                  Text(
                    'Let’s Write Your Story Next',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 20,
                    ),
                  ),

                  Text(
                    'Whether you’re scaling, selling, preserving, or giving — your journey deserves a strategy that evolves with you.',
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

class Serving extends StatelessWidget {
  String mainText;
  String subText;
  String text;
  String keys;
  Serving({
    super.key,
    required this.mainText,
    required this.subText,
    required this.keys,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          mainText,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF223B2E),
            fontSize: 25,
          ),
        ),

        Text(subText, style: TextStyle(fontSize: 18)),

        SizedBox(height: 20),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              keys,
              style: TextStyle(
                fontSize: 18,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),

            Expanded(child: Text(text)),
          ],
        ),
      ],
    );
  }
}

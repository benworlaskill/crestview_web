import 'package:crestview_wealth/components/responsive.dart';
import 'package:flutter/material.dart';

class WealthPlanning extends StatelessWidget {
  const WealthPlanning({super.key});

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
                    'Wealth Planning',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.green.shade900,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Your goals. Your legacy.\n Our blueprint for lasting prosperity.',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF223B2E),
                      fontSize: 30,
                    ),
                  ),

                  SizedBox(height: 50),

                  Wealth(
                    mainText: 'Cash Flow & Budgeting Strategies',
                    subText:
                        'Build a lifestyle that aligns with your values and long-term goals.',
                    text:
                        "At Crestview Wealth, we begin with a deep understanding of your income streams and lifestyle aspirations. We then build a flexible, yet disciplined, budgeting structure that adjusts as your life evolves whether you're transitioning careers, growing a family, or entering retirement. With our proactive planning, clients routinely find themselves saving 10-30% more annually without compromising lifestyle quality.",
                  ),

                  SizedBox(height: 30),

                  Wealth(
                    mainText: 'Retirement Planning',
                    subText:
                        'Your next chapter deserves certainty and freedom.',
                    text:
                        "We tailor personalized retirement roadmaps built around your target retirement age, ideal lifestyle, and legacy goals. Using sophisticated forecasting tools, we stress-test your strategy across market scenarios to ensure sustainable income and peace of mind. Whether it's early retirement, part-time work in your 60s, or relocating abroad, we ensure your future is as ambitious as you are.",
                  ),

                  SizedBox(height: 30),

                  Wealth(
                    mainText: 'Education Funding',
                    subText:
                        'Set your loved ones up for success without derailing your plan.',
                    text:
                        "From 529 plans to trusts and custodial accounts, we design tax-efficient education strategies that preserve your wealth while ensuring your children and grandchildren have access to top-tier education. We balance your financial priorities so funding college doesn't compromise retirement or estate objectives.",
                  ),

                  SizedBox(height: 30),

                  Wealth(
                    mainText: 'Insurance Planning & Risk Management',
                    subText:
                        'Protect what matters most your health, your wealth, your legacy.',
                    text:
                        "We assess existing insurance coverage across life, disability, long-term care, and property to identify gaps or inefficiencies. Then we coordinate with trusted carriers or your existing advisors to secure robust protection. Our team acts as your personal CFO ensuring peace of mind, not over-insurance.",
                  ),

                  SizedBox(height: 30),

                  Wealth(
                    mainText: 'Philanthropic Giving & Charitable Strategies',
                    subText:
                        'Create lasting impact in the causes you care about.',
                    text:
                        "From donor-advised funds to charitable trusts and private foundations, we help you define, structure, and sustain your philanthropic vision. Whether you're funding scholarships, supporting local arts, or backing global healthcare, our strategies amplify both your impact and your tax efficiency.",
                  ),

                  SizedBox(height: 30),

                  Wealth(
                    mainText: 'Net Worth & Goal Tracking',
                    subText: "Know where you stand and where you're headed.",
                    text:
                        "We consolidate and analyze your entire financial picture, from real estate to investment accounts, to track progress against your goals in real time. Through our interactive client portal, you'll see your net worth evolve and stay empowered to pivot as life changes.",
                  ),

                  SizedBox(height: 30),

                  Wealth(
                    mainText: 'Debt Management & Optimization',
                    subText: 'Leverage intelligently. Eliminate strategically.',
                    text:
                        "We optimize debt to minimize interest and maximize flexibility be it managing student loans, real estate mortgages, or business credit lines. Our advisors help clients decide when to borrow, when to repay, and how to use good debt as a strategic wealth building tool.",
                  ),

                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Wealth extends StatelessWidget {
  String mainText;
  String subText;
  String text;
  Wealth({
    super.key,
    required this.mainText,
    required this.subText,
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

        Text(subText, style: TextStyle(fontSize: 16)),

        SizedBox(height: 20),

        Text(text, style: TextStyle(fontSize: 16)),
      ],
    );
  }
}

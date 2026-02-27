import 'package:crestview_wealth/components/responsive.dart';
import 'package:crestview_wealth/model/team.dart';
import 'package:flutter/material.dart';

class TheTeam extends StatelessWidget {
  const TheTeam({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 50),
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
          Wrap(
            children: teams.map((team) => buildteam(team, context)).toList(),
          ),
        ],
      ),
    );
  }

  Widget buildteam(Team team, BuildContext context) {
    return SizedBox(
      width: Responsive.isMobile(context)
          ? Responsive.widthOfScreen(context)
          : Responsive.widthOfScreen(context) / 4,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 30),
            Image.asset(team.imagePath, fit: BoxFit.contain, height: 200),
            SizedBox(height: 12),
            Text(
              team.name,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green.shade900,
                fontSize: 25,
              ),
            ),

            Text(
              team.title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(team.description),
            ),
          ],
        ),
      ),
    );
  }
}

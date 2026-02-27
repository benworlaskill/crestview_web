import 'package:crestview_wealth/components/top_bar.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  final ScrollController scrollController;
  const MyDrawer({super.key, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF223B2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF223B2E),
        elevation: 0,
        leading: IconButton(
          color: Colors.white,
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.close),
        ),
        title: Image.asset('clone/crest2.png', height: 80, width: 120),
      ),
      body: Center(child: TopBar(scrollController: scrollController)),
    );
  }
}

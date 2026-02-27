import 'package:crestview_wealth/components/about_us.dart';
import 'package:crestview_wealth/components/first_comp.dart';
import 'package:crestview_wealth/components/get_in_touch.dart';
import 'package:crestview_wealth/components/my_drawer.dart';
import 'package:crestview_wealth/components/our_advisor.dart';
import 'package:crestview_wealth/components/our_service.dart';
import 'package:crestview_wealth/components/app_footer.dart';
import 'package:crestview_wealth/components/real_stories.dart';
import 'package:crestview_wealth/components/responsive.dart';
import 'package:crestview_wealth/components/top_bar.dart';
import 'package:crestview_wealth/components/who_we_serve.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _globalKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _globalKey,
      // backgroundColor: Colors.green.shade900,
      appBar: AppBar(
        leading: Image.asset('clone/crest2.png'),
        centerTitle: false,
        title: Text(
          'Crestview',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 26,
            color: Colors.white,
          ),
        ),
        toolbarHeight: Responsive.isMobile(context) ? 70 : 100,
        backgroundColor: Color(0xFF223B2E),
        elevation: 0,
        actions: [
          Responsive.isMobile(context)
              ? Padding(
                  padding: EdgeInsets.only(right: 13),
                  child: IconButton(
                    color: Colors.white,
                    onPressed: () {
                      _globalKey.currentState!.openEndDrawer();
                    },
                    icon: Icon(
                      Icons.menu,
                      //  color: const Color(0xFF223B2E),
                      size: 30,
                    ),
                  ),
                )
              : TopBar(scrollController: _scrollController),
        ],
      ),
      endDrawer: Responsive.isMobile(context)
          ? MyDrawer(scrollController: _scrollController)
          : null,

      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  Container(color: const Color(0xFF223B2E), child: FirstComp()),
                  // Container(
                  //  height: MediaQuery.of(context).size.height,
                  // width: MediaQuery.of(context).size.width,
                  // color: Colors.white,
                  // child: Column(
                  //   children: [
                  AboutUs(),
                  OurService(),
                  SizedBox(height: Responsive.isMobile(context) ? 0 : 25),
                  WhoWeServe(),
                  RealStories(),
                  OurAdvisor(),
                  SizedBox(height: Responsive.isMobile(context) ? 0 : 50),
                  GetInTouch(),

                  // ],
                  // ),
                  // ),
                  SizedBox(height: 80),
                  AppFooter(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

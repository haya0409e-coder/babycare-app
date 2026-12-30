import 'package:bottom_navy_bar/bottom_navy_bar.dart';
import 'package:flutter/material.dart';
import 'package:mommy_app/babysitters/babysitters_screen.dart';
import 'package:mommy_app/interviews/interviews_screen.dart';
import 'package:mommy_app/plans/plans_screen.dart';
import 'package:mommy_app/profile/profile_screen.dart';
import 'package:mommy_app/requests/my_requests_screen.dart';

class MainBottomNav extends StatefulWidget {
  const MainBottomNav({Key? key}) : super(key: key);

  @override
  _MainBottomNavState createState() => _MainBottomNavState();
}

class _MainBottomNavState extends State<MainBottomNav> {
  int _currentIndex = 0;
  PageController? _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: PageView(
             controller: _pageController,
             onPageChanged: (index) {
               setState(() => _currentIndex = index);
             },
             children: <Widget>[
               BabySittersScreen(),
               PlansScreen(),
               MyRequestsScreen(),
               InterviewsScreen(),
               ProfileScreen(),
             ]),
      ),
      bottomNavigationBar: BottomNavyBar(
        showElevation: true,
        containerHeight: 65,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        selectedIndex: _currentIndex,
        onItemSelected: (index) {
           setState(() => _currentIndex = index);
           _pageController!.jumpToPage(index);
         },
        items: <BottomNavyBarItem>[
           BottomNavyBarItem(
               inactiveColor: Colors.grey,
               activeColor: Theme.of(context).primaryColor,
               title: Text('Home'),
               icon: Icon(Icons.home_rounded),
             ),
            BottomNavyBarItem(
               inactiveColor: Colors.grey,
               activeColor: Theme.of(context).primaryColor,
               title: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text('Plans'),
                ),
               icon: Icon(Icons.category_rounded),
             ),
            BottomNavyBarItem(
               inactiveColor: Colors.grey,
               activeColor: Theme.of(context).primaryColor,
               title: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text('Requests'),
                ),
               icon: Icon(Icons.edit_note_rounded),
             ),
            BottomNavyBarItem(
               inactiveColor: Colors.grey,
               activeColor: Theme.of(context).primaryColor,
               title: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text("Interviews"),
                ),
               icon: Icon(Icons.video_call_rounded),
             ),
            BottomNavyBarItem(
               inactiveColor: Colors.grey,
               activeColor: Theme.of(context).primaryColor,
               title: Text('Profile'),
               icon: Icon(Icons.person_rounded),
             ),
          ],
       ),
    );
  }
}


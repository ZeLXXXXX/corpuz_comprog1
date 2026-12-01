import 'package:flutter/material.dart';
import 'package:corpuz_comprog1/constants.dart';
import 'package:corpuz_comprog1/screens/newsfeed_screen.dart';
import 'package:corpuz_comprog1/screens/notification_screen.dart';
import 'package:corpuz_comprog1/widgets/custom_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  final List<String> _titles = const [
    appName,
    '$appName Notifications',
    '$appName Explore',
    '$appName Profile',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lpDeepIndigo,
      appBar: AppBar(
        backgroundColor: lpDarkPlum,
        shadowColor: lpWineBerry,
        elevation: 2,
        title: CustomText(
          text: _titles[_selectedIndex],
          fontSize: 24,
          color: lpWarmAmber,
          fontFamily: 'Klavika',
          fontWeight: FontWeight.w700,
        ),
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
        children: const <Widget>[
          NewsfeedScreen(),
          NotificationScreen(),
          _ExploreTabPlaceholder(),
          _ProfileTabPlaceholder(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: lpDarkPlum,
        showUnselectedLabels: false,
        showSelectedLabels: false,
        onTap: _onTappedBar,
        selectedItemColor: lpWarmAmber,
        unselectedItemColor: lpSoftBlush.withValues(alpha: 0.65),
        currentIndex: _selectedIndex,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }
}

class _ExploreTabPlaceholder extends StatelessWidget {
  const _ExploreTabPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CustomText(
        text: 'Explore $appName',
        fontSize: 16,
        color: lpSoftBlush,
        fontFamily: 'Frutiger',
      ),
    );
  }
}

class _ProfileTabPlaceholder extends StatelessWidget {
  const _ProfileTabPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CustomText(
        text: '$appName Profile',
        fontSize: 16,
        color: lpSoftBlush,
        fontFamily: 'Frutiger',
      ),
    );
  }
}
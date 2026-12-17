import 'package:flutter/material.dart';
import '../constants.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';
class HomeScreen extends StatefulWidget {
 const HomeScreen({super.key});
 @override
 State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
 int _selectedIndex = 0;
 static const List<String> _titles = [
   APP_NAME,
   'Notifications',
   'Franklin Lorenzo',
 ];
 @override
 Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       backgroundColor: Colors.white,
       surfaceTintColor: Colors.transparent,
       elevation: 0,
       title: Text(
         _titles[_selectedIndex],
         style: TextStyle(
           color: _selectedIndex == 1
               ? Colors.black
               : FB_PRIMARY,
           fontSize: _selectedIndex == 0 ? 30 : 22,
           fontWeight: FontWeight.bold,
         ),
       ),
     ),
     body: IndexedStack(
       index: _selectedIndex,
       children: const [
         NewsfeedScreen(),
         NotificationScreen(),
         ProfileScreen(),
       ],
     ),
     bottomNavigationBar: BottomNavigationBar(
       type: BottomNavigationBarType.fixed,
       backgroundColor: Colors.white,
       currentIndex: _selectedIndex,
       selectedItemColor: FB_PRIMARY,
       unselectedItemColor: Colors.grey,
       showUnselectedLabels: true,
       onTap: (index) {
         setState(() {
           _selectedIndex = index;
         });
       },
       items: const [
         BottomNavigationBarItem(
           icon: Icon(Icons.home_outlined),
           activeIcon: Icon(Icons.home),
           label: 'Home',
         ),
         BottomNavigationBarItem(
           icon: Icon(Icons.notifications_outlined),
           activeIcon: Icon(Icons.notifications),
           label: 'Notifications',
         ),
         BottomNavigationBarItem(
           icon: Icon(Icons.person_outline),
           activeIcon: Icon(Icons.person),
           label: 'Profile',
         ),
       ],
     ),
   );
 }
}
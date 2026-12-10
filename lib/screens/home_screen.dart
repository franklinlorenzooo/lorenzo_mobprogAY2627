import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/newsfeed_card.dart';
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
   'Profile',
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
           color: _selectedIndex == 0
               ? FB_PRIMARY
               : Colors.black,
           fontSize: _selectedIndex == 0 ? 30 : 22,
           fontWeight: FontWeight.bold,
         ),
       ),
     ),
     body: IndexedStack(
       index: _selectedIndex,
       children: const [
         _FeedPage(),
         _NotificationsPage(),
         _ProfilePage(),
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
// Post data model.
class _PostData {
 final String userName;
 final String content;
 final String date;
 final int likes;
 final bool hasImage;
 final String? imagePath;
 final String? avatarPath;
 const _PostData({
   required this.userName,
   required this.content,
   required this.date,
   this.likes = 0,
   this.hasImage = false,
   this.imagePath,
   this.avatarPath,
 });
}
// Ten sample posts.
//
// hasImage: false
//   Displays a text-only post.
//
// hasImage: true without imagePath
//   Displays a placeholder.
//
// hasImage: true with a valid imagePath
//   Displays the registered asset image.
const List<_PostData> _posts = [
 _PostData(
   userName: 'Alex',
   content: 'Hello everyone! This is my first post.',
   date: 'December 1',
   likes: 12,
 ),
 _PostData(
   userName: 'Bea',
   content: 'Sharing a moment from our school activity.',
   date: 'December 2',
   likes: 24,
   hasImage: true,
 ),
 _PostData(
   userName: 'Carlo',
   content: 'Finally finished my Flutter assignment!',
   date: 'December 3',
   likes: 35,
 ),
 _PostData(
   userName: 'Dani',
   content: 'A little creativity makes every day better.',
   date: 'December 4',
   likes: 18,
   hasImage: true,
 ),
 _PostData(
   userName: 'Ella',
   content: 'What programming language are you learning?',
   date: 'December 5',
   likes: 42,
 ),
 _PostData(
   userName: 'Finn',
   content: 'Our group project is coming together.',
   date: 'December 6',
   likes: 29,
   hasImage: true,
 ),
 _PostData(
   userName: 'Grace',
   content: 'Take a break and drink some water.',
   date: 'December 7',
   likes: 56,
 ),
 _PostData(
   userName: 'Hugo',
   content: 'Working on a new mobile app design.',
   date: 'December 8',
   likes: 31,
   hasImage: true,
 ),
 _PostData(
   userName: 'Iris',
   content: 'Small progress is still progress.',
   date: 'December 9',
   likes: 64,
 ),
 _PostData(
   userName: 'Jules',
   content: 'Happy to be part of this community!',
   date: 'December 10',
   likes: 48,
   hasImage: true,
 ),
];
// Newsfeed page.
class _FeedPage extends StatelessWidget {
 const _FeedPage();
 @override
 Widget build(BuildContext context) {
   return ListView.builder(
     key: const PageStorageKey<String>('newsfeed'),
     padding: const EdgeInsets.only(bottom: 16),
     itemCount: _posts.length,
     itemBuilder: (context, index) {
       final post = _posts[index];
       return NewsFeedCard(
         key: ValueKey<String>('post-$index'),
         userName: post.userName,
         postContent: post.content,
         date: post.date,
         numOfLikes: post.likes,
         hasImage: post.hasImage,
         postImagePath: post.imagePath,
         avatarPath: post.avatarPath,
       );
     },
   );
 }
}
// Notifications page.
class _NotificationsPage extends StatefulWidget {
 const _NotificationsPage();
 @override
 State<_NotificationsPage> createState() =>
     _NotificationsPageState();
}
class _NotificationsPageState
   extends State<_NotificationsPage> {
 final Set<int> _readNotifications = {};
 static const List<String> _actions = [
   'liked your post.',
   'commented on your post.',
   'shared your post.',
   'started following you.',
 ];
 @override
 Widget build(BuildContext context) {
   return Container(
     color: Colors.white,
     child: ListView.separated(
       key: const PageStorageKey<String>('notifications'),
       itemCount: 20,
       separatorBuilder: (context, index) {
         return const Divider(height: 1);
       },
       itemBuilder: (context, index) {
         final post = _posts[index % _posts.length];
         final action = _actions[index % _actions.length];
         final isRead = _readNotifications.contains(index);
         return ListTile(
           contentPadding: const EdgeInsets.symmetric(
             horizontal: 16,
             vertical: 8,
           ),
           tileColor: isRead
               ? Colors.white
               : FB_LIGHT_PRIMARY,
           leading: CircleAvatar(
             backgroundColor: FB_PRIMARY,
             backgroundImage: post.avatarPath != null
                 ? AssetImage(post.avatarPath!)
                 : null,
             child: post.avatarPath == null
                 ? const Icon(
                     Icons.person,
                     color: Colors.white,
                   )
                 : null,
           ),
           title: Text(
             '${post.userName} $action',
             style: TextStyle(
               fontWeight: isRead
                   ? FontWeight.normal
                   : FontWeight.bold,
             ),
           ),
           subtitle: Text(
             'Sample notification ${index + 1}',
           ),
           trailing: Icon(
             isRead ? Icons.check : Icons.circle,
             color: FB_PRIMARY,
             size: isRead ? 20 : 10,
           ),
           onTap: () {
             setState(() {
               _readNotifications.add(index);
             });
           },
         );
       },
     ),
   );
 }
}
// Profile page.
class _ProfilePage extends StatelessWidget {
 const _ProfilePage();
 @override
 Widget build(BuildContext context) {
   return ListView(
     padding: const EdgeInsets.all(20),
     children: [
       Container(
         height: 140,
         decoration: BoxDecoration(
           color: FB_LIGHT_PRIMARY,
           borderRadius: BorderRadius.circular(12),
         ),
         child: const Center(
           child: Icon(
             Icons.photo_outlined,
             size: 50,
             color: FB_PRIMARY,
           ),
         ),
       ),
       const SizedBox(height: 16),
       const Center(
         child: CircleAvatar(
           radius: 45,
           backgroundColor: FB_PRIMARY,
           child: Icon(
             Icons.person,
             size: 55,
             color: Colors.white,
           ),
         ),
       ),
       const SizedBox(height: 12),
       const Text(
         'My Profile',
         textAlign: TextAlign.center,
         style: TextStyle(
           fontSize: 26,
           fontWeight: FontWeight.bold,
         ),
       ),
       const SizedBox(height: 8),
       const Text(
         'Student demonstration profile',
         textAlign: TextAlign.center,
         style: TextStyle(
           color: Colors.grey,
         ),
       ),
       const SizedBox(height: 24),
       const Card(
         color: Colors.white,
         child: Column(
           children: [
             ListTile(
               leading: Icon(
                 Icons.school_outlined,
                 color: FB_PRIMARY,
               ),
               title: Text('Mobile Programming'),
               subtitle: Text(
                 'Flutter laboratory activity',
               ),
             ),
             Divider(height: 1),
             ListTile(
               leading: Icon(
                 Icons.code,
                 color: FB_PRIMARY,
               ),
               title: Text('Learning Flutter'),
               subtitle: Text(
                 'Building interactive interfaces',
               ),
             ),
           ],
         ),
       ),
     ],
   );
 }
}
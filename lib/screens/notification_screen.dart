import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/custom_info.dart' show AppImage;
import 'detail_screen.dart';
class NotificationScreen extends StatefulWidget {
 const NotificationScreen({super.key});
 @override
 State<NotificationScreen> createState() =>
     _NotificationScreenState();
}
class _NotificationScreenState
   extends State<NotificationScreen> {
 final Set<int> _readNotifications = {};
 final Map<int, int> _updatedLikes = {};
 static const List<String> _names = [
   'Alex',
   'Bea',
   'Carlo',
   'Dani',
   'Ella',
   'Finn',
   'Grace',
   'Hugo',
   'Iris',
   'Jules',
 ];
 static const List<String> _contents = [
   'Hello everyone! This is my first post.',
   'Sharing a moment from our school activity.',
   'Finally finished my Flutter assignment!',
   'A little creativity makes every day better.',
   'What programming language are you learning?',
   'Our group project is coming together.',
   'Take a break and drink some water.',
   'Working on a new mobile app design.',
   'Small progress is still progress.',
   'Happy to be part of this community!',
 ];
 static const List<int> _likes = [
   12,
   24,
   35,
   18,
   42,
   29,
   56,
   31,
   64,
   48,
 ];
 // Network image, asset image, and empty-image examples.
 static const List<String> _avatars = [
   'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
   'assets/images/cat.jpg',
   '',
 ];
 static const List<String> _images = [
   '',
   'https://picsum.photos/id/237/600/400',
   '',
   'assets/images/owl.jpg',
   '',
   '',
   '',
   'https://picsum.photos/id/1025/600/400',
   '',
   '',
 ];
 static const List<String> _actions = [
   'liked your post.',
   'commented on your post.',
   'shared your post.',
   'started following you.',
 ];
 void _openPost(
   int notificationIndex,
   int postIndex,
   String avatar,
 ) {
   setState(() {
     _readNotifications.add(notificationIndex);
   });
   Navigator.push<void>(
     context,
     MaterialPageRoute<void>(
       builder: (context) => DetailScreen(
         userName: _names[postIndex],
         postContent: _contents[postIndex],
         date: 'December ${postIndex + 1}',
         numOfLikes:
             _updatedLikes[postIndex] ?? _likes[postIndex],
         imageUrl: _images[postIndex],
         profileImageUrl: avatar,
         hasImage: postIndex.isOdd,
         onLikeChanged: (count) {
           if (!mounted) {
             return;
           }
           setState(() {
             _updatedLikes[postIndex] = count;
           });
         },
       ),
     ),
   );
 }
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
         final postIndex = index % _names.length;
         final avatar =
             _avatars[postIndex % _avatars.length];
         final action =
             _actions[index % _actions.length];
         final isRead =
             _readNotifications.contains(index);
         return ListTile(
           contentPadding: const EdgeInsets.symmetric(
             horizontal: 16,
             vertical: 8,
           ),
           tileColor: isRead
               ? Colors.white
               : FB_LIGHT_PRIMARY,
           leading: ClipOval(
             child: AppImage(
               source: avatar,
               width: 44,
               height: 44,
               fallbackIcon: Icons.person,
               iconSize: 28,
             ),
           ),
           title: Text(
             '${_names[postIndex]} $action',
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
             _openPost(index, postIndex, avatar);
           },
         );
       },
     ),
   );
 }
}
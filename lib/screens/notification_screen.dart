import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/custom_info.dart' show AppImage;
class NotificationScreen extends StatefulWidget {
 const NotificationScreen({super.key});
 @override
 State<NotificationScreen> createState() =>
     _NotificationScreenState();
}
class _NotificationScreenState
   extends State<NotificationScreen> {
 final Set<int> _readNotifications = {};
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
 // Network image, asset image, and empty image examples.
 static const List<String> _avatars = [
   'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
   'assets/images/owl.jpg',
   '',
 ];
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
         final name = _names[index % _names.length];
         final avatar = _avatars[index % _avatars.length];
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
             '$name $action',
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
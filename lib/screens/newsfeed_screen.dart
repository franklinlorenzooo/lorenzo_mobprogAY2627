import 'package:flutter/material.dart';
import '../widgets/post_card.dart';
class NewsfeedScreen extends StatelessWidget {
 const NewsfeedScreen({super.key});
 @override
 Widget build(BuildContext context) {
   return ListView.builder(
     key: const PageStorageKey<String>('newsfeed'),
     padding: const EdgeInsets.only(bottom: 16),
     itemCount: _posts.length,
     itemBuilder: (context, index) {
       final post = _posts[index];
       return PostCard(
         key: ValueKey<String>('post-$index'),
         userName: post.userName,
         postContent: post.content,
         date: post.date,
         numOfLikes: post.likes,
         hasImage: post.hasImage,
         imageUrl: post.imagePath,
         profileImageUrl: post.avatarPath,
       );
     },
   );
 }
}
// Post data stays inside this existing file.
class _PostData {
 const _PostData({
   required this.userName,
   required this.content,
   required this.date,
   this.likes = 0,
   this.hasImage = false,
   this.imagePath,
   this.avatarPath,
 });
 final String userName;
 final String content;
 final String date;
 final int likes;
 final bool hasImage;
 final String? imagePath;
 final String? avatarPath;
}
// Demonstrates network images, asset images, and empty values.
const List<_PostData> _posts = [
 _PostData(
   userName: 'Alex',
   content: 'Hello everyone! This is my first post.',
   date: 'December 1',
   likes: 12,
   avatarPath:
       'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
 ),
 _PostData(
   userName: 'Bea',
   content: 'Sharing a moment from our school activity.',
   date: 'December 2',
   likes: 24,
   hasImage: true,
   imagePath: 'https://picsum.photos/id/237/600/400',
   avatarPath: 'assets/images/owl.jpg',
 ),
 _PostData(
   userName: 'Carlo',
   content: 'Finally finished my Flutter assignment!',
   date: 'December 3',
   likes: 35,
   avatarPath: '',
 ),
 _PostData(
   userName: 'Dani',
   content: 'A little creativity makes every day better.',
   date: 'December 4',
   likes: 18,
   hasImage: true,
   imagePath: 'assets/images/owl.jpg',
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
   imagePath: '',
   avatarPath: '',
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
   imagePath: 'https://picsum.photos/id/1025/600/400',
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
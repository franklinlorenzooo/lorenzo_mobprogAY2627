import 'package:flutter/material.dart';
import '../constants.dart';
class DetailScreen extends StatefulWidget {
 const DetailScreen({
   super.key,
   required this.userName,
   required this.postContent,
   required this.date,
   this.numOfLikes = 0,
   this.imageUrl = '',
   this.profileImageUrl = '',
   this.hasImage = false,
   this.onLikeChanged,
 });
 final String userName;
 final String postContent;
 final String date;
 final int numOfLikes;
 final String imageUrl;
 final String profileImageUrl;
 final bool hasImage;
 final ValueChanged<int>? onLikeChanged;
 @override
 State<DetailScreen> createState() => _DetailScreenState();
}
class _DetailScreenState extends State<DetailScreen> {
 late int _likes;
 @override
 void initState() {
   super.initState();
   _likes = widget.numOfLikes;
 }
 void _addLike() {
   setState(() {
     _likes++;
   });
   widget.onLikeChanged?.call(_likes);
 }
 // Image helper stays inside this existing file.
 Widget _image(
   String source, {
   required double height,
   double? width,
   IconData fallbackIcon = Icons.image_outlined,
 }) {
   Widget fallback() {
     return Container(
       width: width,
       height: height,
       color: const Color(0xFFE7F3FF),
       alignment: Alignment.center,
       child: Icon(
         fallbackIcon,
         color: FB_PRIMARY,
         size: 32,
       ),
     );
   }
   final value = source.trim();
   if (value.isEmpty) {
     return fallback();
   }
   final scheme =
       Uri.tryParse(value)?.scheme.toLowerCase();
   if (scheme == 'http' || scheme == 'https') {
     return Image.network(
       value,
       width: width,
       height: height,
       fit: BoxFit.cover,
       errorBuilder: (context, error, stackTrace) {
         return fallback();
       },
     );
   }
   return Image.asset(
     value,
     width: width,
     height: height,
     fit: BoxFit.cover,
     errorBuilder: (context, error, stackTrace) {
       return fallback();
     },
   );
 }
 @override
 Widget build(BuildContext context) {
   final showImage =
       widget.hasImage || widget.imageUrl.trim().isNotEmpty;
   return Scaffold(
     appBar: AppBar(
       centerTitle: true,
       title: Text(widget.userName),
     ),
     body: SingleChildScrollView(
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           if (showImage)
             _image(
               widget.imageUrl,
               width: double.infinity,
               height: 260,
             ),
           Padding(
             padding: const EdgeInsets.all(16),
             child: Row(
               children: [
                 ClipOval(
                   child: _image(
                     widget.profileImageUrl,
                     width: 50,
                     height: 50,
                     fallbackIcon: Icons.person,
                   ),
                 ),
                 const SizedBox(width: 10),
                 Expanded(
                   child: Column(
                     crossAxisAlignment:
                         CrossAxisAlignment.start,
                     children: [
                       Text(
                         widget.userName,
                         style: const TextStyle(
                           fontSize: 18,
                           fontWeight: FontWeight.bold,
                         ),
                       ),
                       Row(
                         children: [
                           Flexible(
                             child: Text(
                               widget.date,
                               style: const TextStyle(
                                 color: Colors.grey,
                               ),
                             ),
                           ),
                           const SizedBox(width: 4),
                           const Icon(
                             Icons.public,
                             size: 14,
                             color: Colors.grey,
                           ),
                         ],
                       ),
                     ],
                   ),
                 ),
                 const Icon(Icons.more_horiz),
               ],
             ),
           ),
           Padding(
             padding: const EdgeInsets.symmetric(
               horizontal: 16,
             ),
             child: Text(
               widget.postContent,
               style: const TextStyle(fontSize: 16),
             ),
           ),
           const SizedBox(height: 24),
           const Divider(),
           Row(
             children: [
               Expanded(
                 child: TextButton.icon(
                   onPressed: _addLike,
                   icon: const Icon(
                     Icons.thumb_up,
                     color: FB_PRIMARY,
                   ),
                   label: Text(
                     '$_likes',
                     style: const TextStyle(
                       color: FB_PRIMARY,
                     ),
                   ),
                 ),
               ),
               Expanded(
                 child: TextButton.icon(
                   onPressed: () {},
                   icon: const Icon(
                     Icons.comment,
                     color: FB_PRIMARY,
                   ),
                   label: const Text(
                     'Comment',
                     style: TextStyle(
                       color: FB_PRIMARY,
                     ),
                   ),
                 ),
               ),
               Expanded(
                 child: TextButton.icon(
                   onPressed: () => debugPrint('Shared'),
                   icon: const Icon(
                     Icons.redo,
                     color: FB_PRIMARY,
                   ),
                   label: const Text(
                     'Share',
                     style: TextStyle(
                       color: FB_PRIMARY,
                     ),
                   ),
                 ),
               ),
             ],
           ),
         ],
       ),
     ),
   );
 }
}
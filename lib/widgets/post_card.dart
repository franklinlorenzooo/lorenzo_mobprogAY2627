import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';
import 'custom_info.dart' show AppImage;
class PostCard extends StatefulWidget {
 final String userName;
 final String postContent;
 final String date;
 final int numOfLikes;
 final bool hasImage;
 final String? postImagePath;
 final String? avatarPath;
 final String? imageUrl;
 final String? profileImageUrl;
 const PostCard({
   super.key,
   required this.userName,
   required this.postContent,
   required this.date,
   this.numOfLikes = 0,
   this.hasImage = false,
   this.postImagePath,
   this.avatarPath,
   this.imageUrl,
   this.profileImageUrl,
 });
 @override
 State<PostCard> createState() => _PostCardState();
}
class _PostCardState extends State<PostCard> {
 bool _isLiked = false;
 bool _showComments = false;
 int _detailLikeOffset = 0;
 final List<String> _comments = [];
 final TextEditingController _commentController =
     TextEditingController();
 final FocusNode _commentFocusNode = FocusNode();
 int get _likeCount =>
     widget.numOfLikes +
     _detailLikeOffset +
     (_isLiked ? 1 : 0);
 String _resolveImageSource(
   String? preferred,
   String? existing,
 ) {
   final source = preferred?.trim() ?? '';
   return source.isNotEmpty
       ? source
       : (existing?.trim() ?? '');
 }
 void _openDetail() {
   Navigator.push<void>(
     context,
     MaterialPageRoute<void>(
       builder: (context) => DetailScreen(
         userName: widget.userName,
         postContent: widget.postContent,
         date: widget.date,
         numOfLikes: _likeCount,
         imageUrl: _resolveImageSource(
           widget.imageUrl,
           widget.postImagePath,
         ),
         profileImageUrl: _resolveImageSource(
           widget.profileImageUrl,
           widget.avatarPath,
         ),
         hasImage: widget.hasImage,
         onLikeChanged: (count) {
           if (!mounted) {
             return;
           }
           setState(() {
             _detailLikeOffset =
                 count -
                 widget.numOfLikes -
                 (_isLiked ? 1 : 0);
           });
         },
       ),
     ),
   );
 }
 void _toggleLike() {
   setState(() {
     _isLiked = !_isLiked;
   });
 }
 void _submitComment() {
   final comment = _commentController.text.trim();
   if (comment.isEmpty) {
     return;
   }
   setState(() {
     _comments.add(comment);
     _showComments = true;
   });
   _commentController.clear();
   _commentFocusNode.unfocus();
 }
 @override
 void dispose() {
   _commentController.dispose();
   _commentFocusNode.dispose();
   super.dispose();
 }
 Widget _buildActionButton({
   required IconData icon,
   required String label,
   required VoidCallback onTap,
   bool isActive = false,
 }) {
   final color =
       isActive ? FB_PRIMARY : Colors.grey[700]!;
   return Expanded(
     child: InkWell(
       onTap: onTap,
       borderRadius: BorderRadius.circular(
         ScreenUtil().setSp(5),
       ),
       child: Padding(
         padding: EdgeInsets.symmetric(
           vertical: ScreenUtil().setHeight(6),
         ),
         child: Row(
           mainAxisAlignment: MainAxisAlignment.center,
           children: [
             Icon(
               icon,
               color: color,
               size: ScreenUtil().setSp(18),
             ),
             SizedBox(
               width: ScreenUtil().setWidth(5),
             ),
             CustomText(
               text: label,
               fontSize: ScreenUtil().setSp(12),
               color: color,
               fontWeight: FontWeight.w600,
             ),
           ],
         ),
       ),
     ),
   );
 }
 @override
 Widget build(BuildContext context) {
   final postImageSource = _resolveImageSource(
     widget.imageUrl,
     widget.postImagePath,
   );
   final avatarSource = _resolveImageSource(
     widget.profileImageUrl,
     widget.avatarPath,
   );
   final showPostImage =
       widget.hasImage || postImageSource.isNotEmpty;
   return Card(
     margin: EdgeInsets.all(
       ScreenUtil().setSp(10),
     ),
     elevation: 2,
     child: InkWell(
       onTap: _openDetail,
       child: Padding(
         padding: EdgeInsets.all(
           ScreenUtil().setSp(10),
         ),
         child: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             // Post author.
             Row(
               children: [
                 CircleAvatar(
                   radius: ScreenUtil().setSp(18),
                   backgroundColor: Colors.grey[300],
                   child: ClipOval(
                     child: AppImage(
                       source: avatarSource,
                       width: ScreenUtil().setSp(36),
                       height: ScreenUtil().setSp(36),
                       fallbackIcon: Icons.person,
                       iconSize: ScreenUtil().setSp(20),
                     ),
                   ),
                 ),
                 SizedBox(
                   width: ScreenUtil().setWidth(10),
                 ),
                 Expanded(
                   child: Column(
                     crossAxisAlignment:
                         CrossAxisAlignment.start,
                     children: [
                       CustomText(
                         text: widget.userName,
                         fontSize: ScreenUtil().setSp(15),
                         color: Colors.black,
                         fontWeight: FontWeight.bold,
                       ),
                       Row(
                         children: [
                           CustomText(
                             text: '${widget.date} · ',
                             fontSize:
                                 ScreenUtil().setSp(12),
                             color: Colors.grey,
                           ),
                           Icon(
                             Icons.public,
                             color: Colors.grey,
                             size: ScreenUtil().setSp(14),
                           ),
                         ],
                       ),
                     ],
                   ),
                 ),
                 const Icon(Icons.more_horiz),
               ],
             ),
             SizedBox(
               height: ScreenUtil().setHeight(8),
             ),
             // Post text.
             CustomText(
               text: widget.postContent,
               fontSize: ScreenUtil().setSp(12),
               color: Colors.black,
             ),
             SizedBox(
               height: ScreenUtil().setHeight(8),
             ),
             // Asset or network image.
             if (showPostImage)
               ClipRRect(
                 borderRadius: BorderRadius.circular(
                   ScreenUtil().setSp(8),
                 ),
                 child: AppImage(
                   source: postImageSource,
                   width: double.infinity,
                   height: ScreenUtil().setHeight(200),
                 ),
               ),
             SizedBox(
               height: ScreenUtil().setHeight(8),
             ),
             // Like count.
             Row(
               children: [
                 Container(
                   padding: EdgeInsets.all(
                     ScreenUtil().setSp(4),
                   ),
                   decoration: const BoxDecoration(
                     color: FB_PRIMARY,
                     shape: BoxShape.circle,
                   ),
                   child: Icon(
                     Icons.thumb_up,
                     color: Colors.white,
                     size: ScreenUtil().setSp(10),
                   ),
                 ),
                 SizedBox(
                   width: ScreenUtil().setWidth(5),
                 ),
                 CustomText(
                   text: _likeCount.toString(),
                   fontSize: ScreenUtil().setSp(12),
                   color: Colors.grey[700]!,
                 ),
               ],
             ),
             Divider(
               height: ScreenUtil().setHeight(12),
               thickness: 1,
             ),
             // Post actions.
             Row(
               children: [
                 _buildActionButton(
                   icon: _isLiked
                       ? Icons.thumb_up
                       : Icons.thumb_up_alt_outlined,
                   label: _isLiked ? 'Liked' : 'Like',
                   isActive: _isLiked,
                   onTap: _toggleLike,
                 ),
                 _buildActionButton(
                   icon: Icons.mode_comment_outlined,
                   label: 'Comment',
                   onTap: () {
                     _commentFocusNode.requestFocus();
                   },
                 ),
                 _buildActionButton(
                   icon: Icons.redo_outlined,
                   label: 'Share',
                   onTap: () => debugPrint('Shared'),
                 ),
               ],
             ),
             Divider(
               height: ScreenUtil().setHeight(12),
               thickness: 1,
             ),
             // Comment input.
             Row(
               crossAxisAlignment:
                   CrossAxisAlignment.center,
               children: [
                 CircleAvatar(
                   radius: ScreenUtil().setSp(14),
                   backgroundColor: Colors.grey[300],
                   child: Icon(
                     Icons.person,
                     size: ScreenUtil().setSp(16),
                     color: Colors.grey[700],
                   ),
                 ),
                 SizedBox(
                   width: ScreenUtil().setWidth(10),
                 ),
                 Expanded(
                   child: TextField(
                     controller: _commentController,
                     focusNode: _commentFocusNode,
                     textInputAction: TextInputAction.send,
                     style: TextStyle(
                       fontSize: ScreenUtil().setSp(12),
                       color: Colors.black,
                     ),
                     decoration: InputDecoration(
                       hintText: 'Write a comment...',
                       hintStyle: TextStyle(
                         fontSize: ScreenUtil().setSp(11),
                         color: Colors.grey,
                       ),
                       filled: true,
                       fillColor: Colors.grey[200],
                       isDense: true,
                       contentPadding:
                           EdgeInsets.symmetric(
                         horizontal:
                             ScreenUtil().setWidth(12),
                         vertical:
                             ScreenUtil().setHeight(10),
                       ),
                       border: OutlineInputBorder(
                         borderRadius:
                             BorderRadius.circular(
                           ScreenUtil().setSp(15),
                         ),
                         borderSide: BorderSide.none,
                       ),
                     ),
                     onSubmitted: (_) => _submitComment(),
                   ),
                 ),
                 IconButton(
                   tooltip: 'Post comment',
                   icon: const Icon(
                     Icons.send,
                     color: FB_PRIMARY,
                   ),
                   onPressed: _submitComment,
                 ),
               ],
             ),
             TextButton(
               onPressed: () {
                 setState(() {
                   _showComments = !_showComments;
                 });
               },
               child: Text(
                 _showComments
                     ? 'Hide comments'
                     : 'View comments (${_comments.length})',
                 style: TextStyle(
                   fontSize: ScreenUtil().setSp(12),
                   fontWeight: FontWeight.bold,
                   color: Colors.grey[700],
                 ),
               ),
             ),
             if (_showComments) ...[
               if (_comments.isEmpty)
                 Padding(
                   padding: EdgeInsets.all(
                     ScreenUtil().setSp(8),
                   ),
                   child: const Text(
                     'No comments yet.',
                     style: TextStyle(
                       color: Colors.grey,
                     ),
                   ),
                 ),
               for (final comment in _comments)
                 Container(
                   width: double.infinity,
                   margin: EdgeInsets.only(
                     bottom: ScreenUtil().setHeight(8),
                   ),
                   padding: EdgeInsets.all(
                     ScreenUtil().setSp(10),
                   ),
                   decoration: BoxDecoration(
                     color: Colors.grey[100],
                     borderRadius:
                         BorderRadius.circular(
                       ScreenUtil().setSp(10),
                     ),
                   ),
                   child: Text(
                     comment,
                     style: TextStyle(
                       fontSize: ScreenUtil().setSp(12),
                       color: Colors.black,
                     ),
                   ),
                 ),
             ],
           ],
         ),
       ),
     ),
   );
 }
}
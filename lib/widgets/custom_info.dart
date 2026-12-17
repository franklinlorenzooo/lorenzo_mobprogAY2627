import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_font.dart';
import '../screens/detail_screen.dart';
class CustomInformation extends StatelessWidget {
 const CustomInformation({
   super.key,
   required this.name,
   required this.post,
   required this.description,
   this.imageUrl,
   this.icon,
   this.postPrefix = 'Posted: ',
   this.profileImageUrl,
   this.date = '',
   this.numOfLikes = 0,
   this.atProfile = false,
 });
 final String name;
 final String post;
 final String description;
 final String? imageUrl;
 final String? profileImageUrl;
 final Widget? icon;
 final String postPrefix;
 final String date;
 final int numOfLikes;
 final bool atProfile;
 @override
 Widget build(BuildContext context) {
   final size = ScreenUtil().setSp(50);
   final avatarSource = profileImageUrl ?? imageUrl;
   return InkWell(
     onTap: atProfile
         ? null
         : () {
             Navigator.push<void>(
               context,
               MaterialPageRoute<void>(
                 builder: (context) => DetailScreen(
                   userName: name,
                   postContent: description,
                   date: date,
                   numOfLikes: numOfLikes,
                   imageUrl: imageUrl ?? '',
                   profileImageUrl: avatarSource ?? '',
                 ),
               ),
             );
           },
     child: Padding(
       padding: EdgeInsets.all(
         ScreenUtil().setSp(15),
       ),
       child: Row(
         children: [
           SizedBox(
             width: size,
             height: size,
             child: icon != null
                 ? Center(child: icon)
                 : ClipRRect(
                     borderRadius: BorderRadius.circular(8),
                     child: AppImage(
                       source: avatarSource,
                       width: size,
                       height: size,
                       fallbackIcon: Icons.person,
                       iconSize: 35,
                     ),
                   ),
           ),
           SizedBox(
             width: ScreenUtil().setWidth(10),
           ),
           Expanded(
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 CustomFont(
                   text: name,
                   fontSize: ScreenUtil().setSp(20),
                   color: Colors.black,
                   fontWeight: FontWeight.w600,
                 ),
                 CustomFont(
                   text: '$postPrefix$post',
                   fontSize: ScreenUtil().setSp(13),
                   color: Colors.black,
                 ),
                 if (date.trim().isNotEmpty)
                   CustomFont(
                     text: date,
                     fontSize: ScreenUtil().setSp(12),
                     color: Colors.grey,
                   ),
                 if (description.trim().isNotEmpty)
                   CustomFont(
                     text: description,
                     fontSize: ScreenUtil().setSp(12),
                     color: Colors.black,
                     fontStyle: FontStyle.italic,
                   ),
               ],
             ),
           ),
           const Icon(Icons.more_horiz),
         ],
       ),
     ),
   );
 }
}
// This helper stays inside custom_info.dart.
class AppImage extends StatelessWidget {
 const AppImage({
   super.key,
   this.source,
   this.width,
   this.height,
   this.fit = BoxFit.cover,
   this.fallbackIcon = Icons.image_outlined,
   this.iconSize = 36,
 });
 final String? source;
 final double? width;
 final double? height;
 final BoxFit fit;
 final IconData fallbackIcon;
 final double iconSize;
 Widget _fallback() {
   return Container(
     width: width,
     height: height,
     color: const Color(0xFFE7F3FF),
     alignment: Alignment.center,
     child: Icon(
       fallbackIcon,
       size: iconSize,
       color: const Color(0xFF1877F2),
     ),
   );
 }
 @override
 Widget build(BuildContext context) {
   final value = source?.trim() ?? '';
   if (value.isEmpty) {
     return _fallback();
   }
   final scheme =
       Uri.tryParse(value)?.scheme.toLowerCase();
   if (scheme == 'http' || scheme == 'https') {
     return Image.network(
       value,
       width: width,
       height: height,
       fit: fit,
       errorBuilder: (context, error, stackTrace) {
         return _fallback();
       },
     );
   }
   return Image.asset(
     value,
     width: width,
     height: height,
     fit: fit,
     errorBuilder: (context, error, stackTrace) {
       return _fallback();
     },
   );
 }
}
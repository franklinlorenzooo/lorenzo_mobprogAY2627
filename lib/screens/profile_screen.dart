import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
class ProfileScreen extends StatelessWidget {
 const ProfileScreen({super.key});
 static const String _name = 'Franklin Lorenzo';
 // Sample images. Replace with your own asset paths or URLs.
 static const String _avatar =
     'assets/images/profile_picture.jpg';
 static const String _cover =
     'https://picsum.photos/id/1018/800/400';
 static const List<String> _photos = [
   'https://picsum.photos/id/237/400/400',
   'https://picsum.photos/id/1025/400/400',
   'https://picsum.photos/id/1074/400/400',
   'assets/images/owl.jpg',
 ];
 Widget _header() {
   return Column(
     crossAxisAlignment: CrossAxisAlignment.start,
     children: [
       SizedBox(
         height: 230,
         child: Stack(
           children: [
             const AppImage(
               source: _cover,
               width: double.infinity,
               height: 180,
             ),
             Positioned(
               left: 20,
               bottom: 0,
               child: Stack(
                 children: [
                   Container(
                     padding: const EdgeInsets.all(4),
                     decoration: const BoxDecoration(
                       color: Colors.white,
                       shape: BoxShape.circle,
                     ),
                     child: const ClipOval(
                       child: AppImage(
                         source: _avatar,
                         width: 100,
                         height: 100,
                         fallbackIcon: Icons.person,
                         iconSize: 55,
                       ),
                     ),
                   ),
                   Positioned(
                     right: 0,
                     bottom: 4,
                     child: CircleAvatar(
                       radius: 16,
                       backgroundColor: Colors.grey[200],
                       child: const Icon(
                         Icons.camera_alt,
                         size: 18,
                         color: Colors.black,
                       ),
                     ),
                   ),
                 ],
               ),
             ),
           ],
         ),
       ),
       Padding(
         padding: const EdgeInsets.fromLTRB(
           20,
           12,
           20,
           16,
         ),
         child: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             const Text(
               _name,
               style: TextStyle(
                 fontSize: 24,
                 fontWeight: FontWeight.bold,
               ),
             ),
             const SizedBox(height: 8),
             // Wrap prevents the counts overflowing narrow screens.
             const Wrap(
               spacing: 12,
               runSpacing: 4,
               children: [
                 Text.rich(
                   TextSpan(
                     children: [
                       TextSpan(
                         text: '1M ',
                         style: TextStyle(
                           fontWeight: FontWeight.bold,
                         ),
                       ),
                       TextSpan(text: 'followers'),
                     ],
                   ),
                 ),
                 Text.rich(
                   TextSpan(
                     children: [
                       TextSpan(
                         text: '2,000 ',
                         style: TextStyle(
                           fontWeight: FontWeight.bold,
                         ),
                       ),
                       TextSpan(text: 'following'),
                     ],
                   ),
                 ),
               ],
             ),
             const SizedBox(height: 12),
             Wrap(
               spacing: 10,
               runSpacing: 8,
               children: [
                 CustomButton(
                   buttonName: 'Follow',
                   onPressed: () {},
                 ),
                 CustomButton(
                   buttonName: 'Message',
                   buttonType: 'outlined',
                   onPressed: () {},
                 ),
               ],
             ),
           ],
         ),
       ),
     ],
   );
 }
 Widget _posts() {
   return ListView(
     key: const PageStorageKey<String>('profile-posts'),
     padding: const EdgeInsets.only(bottom: 16),
     children: const [
       PostCard(
         key: ValueKey<String>('franklin-post-1'),
         userName: _name,
         postContent: 'Kamusta',
         numOfLikes: 100,
         date: 'October 11',
         profileImageUrl: _avatar,
       ),
       PostCard(
         key: ValueKey<String>('franklin-post-2'),
         userName: _name,
         postContent:
             'Exploring Flutter network images and custom widgets!',
         numOfLikes: 100,
         date: 'October 11',
         imageUrl: 'https://picsum.photos/id/237/600/400',
         profileImageUrl: _avatar,
       ),
       PostCard(
         key: ValueKey<String>('franklin-post-3'),
         userName: _name,
         postContent: 'Testing local asset image in PostCard.',
         numOfLikes: 100,
         date: 'October 11',
         imageUrl: 'assets/images/owl.jpg',
         profileImageUrl: 'assets/images/owl.jpg',
       ),
     ],
   );
 }
 Widget _about() {
   return ListView(
     key: const PageStorageKey<String>('profile-about'),
     padding: const EdgeInsets.symmetric(vertical: 12),
     children: const [
       CustomInformation(
         name: 'Works at',
         post: 'National University',
         description: '',
         postPrefix: '',
         icon: Icon(
           Icons.work_outline,
           color: FB_PRIMARY,
           size: 35,
         ),
       ),
       Divider(height: 1),
       CustomInformation(
         name: 'Graduated from',
         post: 'National University',
         description: '',
         postPrefix: '',
         icon: Icon(
           Icons.school_outlined,
           color: FB_PRIMARY,
           size: 35,
         ),
       ),
     ],
   );
 }
 Widget _photoGrid() {
   return GridView.builder(
     key: const PageStorageKey<String>('profile-photos'),
     padding: const EdgeInsets.all(16),
     gridDelegate:
         const SliverGridDelegateWithFixedCrossAxisCount(
       crossAxisCount: 2,
       mainAxisSpacing: 10,
       crossAxisSpacing: 10,
     ),
     itemCount: _photos.length,
     itemBuilder: (context, index) {
       return ClipRRect(
         borderRadius: BorderRadius.circular(8),
         child: AppImage(
           source: _photos[index],
         ),
       );
     },
   );
 }
 @override
 Widget build(BuildContext context) {
   return DefaultTabController(
     length: 3,
     child: ColoredBox(
       color: Colors.white,
       child: NestedScrollView(
         headerSliverBuilder: (
           context,
           innerBoxIsScrolled,
         ) {
           return [
             SliverToBoxAdapter(
               child: _header(),
             ),
           ];
         },
         body: Column(
           children: [
             const Material(
               color: Colors.white,
               child: TabBar(
                 labelColor: FB_PRIMARY,
                 unselectedLabelColor: Colors.black,
                 indicatorColor: FB_PRIMARY,
                 tabs: [
                   Tab(text: 'Posts'),
                   Tab(text: 'About'),
                   Tab(text: 'Photos'),
                 ],
               ),
             ),
             Expanded(
               child: TabBarView(
                 children: [
                   _KeepAliveTab(
                     child: _posts(),
                   ),
                   _KeepAliveTab(
                     child: _about(),
                   ),
                   _KeepAliveTab(
                     child: _photoGrid(),
                   ),
                 ],
               ),
             ),
           ],
         ),
       ),
     ),
   );
 }
}
// Keeps the profile tab widgets alive when changing tabs.
class _KeepAliveTab extends StatefulWidget {
 const _KeepAliveTab({
   required this.child,
 });
 final Widget child;
 @override
 State<_KeepAliveTab> createState() =>
     _KeepAliveTabState();
}
class _KeepAliveTabState extends State<_KeepAliveTab>
   with AutomaticKeepAliveClientMixin<_KeepAliveTab> {
 @override
 bool get wantKeepAlive => true;
 @override
 Widget build(BuildContext context) {
   super.build(context);
   return widget.child;
 }
}
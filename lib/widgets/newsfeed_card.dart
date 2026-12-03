import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? postImagePath;
  final String? avatarPath;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    required this.date,
    this.postImagePath,
    this.avatarPath,
  });

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(5)),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(6)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: Colors.grey[700],
                size: ScreenUtil().setSp(18),
              ),
              SizedBox(width: ScreenUtil().setWidth(5)),
              CustomText(
                text: label,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.grey[700]!,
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
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: ScreenUtil().setSp(18),
                  backgroundColor: Colors.grey[300],
                  backgroundImage:
                      avatarPath != null ? AssetImage(avatarPath!) : null,
                  child: avatarPath == null
                      ? Icon(Icons.person, color: Colors.grey[700])
                      : null,
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: '$date · ',
                          fontSize: ScreenUtil().setSp(12),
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
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(8)),
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(8)),
            if (hasImage)
              ClipRRect(
                borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
                child: postImagePath != null
                    ? Image.asset(
                        postImagePath!,
                        width: double.infinity,
                        height: ScreenUtil().setHeight(200),
                        fit: BoxFit.cover,
                      )
                    : SizedBox(
                        height: ScreenUtil().setHeight(200),
                        child: const Placeholder(),
                      ),
              ),
            SizedBox(height: ScreenUtil().setHeight(8)),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(ScreenUtil().setSp(4)),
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
                SizedBox(width: ScreenUtil().setWidth(5)),
                CustomText(
                  text: numOfLikes.toString(),
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey[700]!,
                ),
              ],
            ),
            Divider(height: ScreenUtil().setHeight(12), thickness: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(
                  icon: Icons.thumb_up_alt_outlined,
                  label: 'Like',
                  onTap: () => debugPrint('Liked'),
                ),
                _buildActionButton(
                  icon: Icons.mode_comment_outlined,
                  label: 'Comment',
                  onTap: () => debugPrint('Commented'),
                ),
                _buildActionButton(
                  icon: Icons.redo_outlined,
                  label: 'Share',
                  onTap: () => debugPrint('Shared'),
                ),
              ],
            ),
            Divider(height: ScreenUtil().setHeight(12), thickness: 1),
            Row(
              children: [
                CircleAvatar(
                  radius: ScreenUtil().setSp(14),
                  backgroundColor: Colors.grey[300],
                  backgroundImage:
                      avatarPath != null ? AssetImage(avatarPath!) : null,
                  child: avatarPath == null
                      ? Icon(
                          Icons.person,
                          size: ScreenUtil().setSp(16),
                          color: Colors.grey[700],
                        )
                      : null,
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: ScreenUtil().setSp(12)),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(30),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(15)),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(8)),
            CustomText(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.grey[700]!,
            ),
          ],
        ),
      ),
    );
  }
}
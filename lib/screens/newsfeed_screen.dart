import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Cyrus Robles',
          postContent: 'Kamusta',
          numOfLikes: 765,
          date: 'October 11',
          avatarPath: 'assets/images/profile1.jpg',
        ),
        NewsFeedCard(
          userName: 'Roben Juanatas',
          postContent: 'Kicking off the holiday season with ICpEP-NCR!',
          numOfLikes: 1234,
          hasImage: true,
          postImagePath: 'assets/images/tgvsb.jpg',
          avatarPath: 'assets/images/profile2.jpg',
          date: 'December 2',
        ),
      ],
    );
  }
}
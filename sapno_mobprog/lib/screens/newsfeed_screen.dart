import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Angela Sapno',
          postContent: 'Kamusta',
          numOfLikes: 100,
          numOfComments: 10,
          numOfShares: 2,
          date: 'October 11',
        ),
        NewsFeedCard(
          userName: 'Karel Santos',
          postContent: 'Kicking off the holiday season with ICpEP-NCR!',
          numOfLikes: 200,
          numOfComments: 42,
          numOfShares: 5,
          hasImage: true,
          postImagePath: 'assets/images/owl.jpg',
          date: 'December 2',
        ),
        NewsFeedCard(
          userName: 'Angela Sapno',
          postContent: 'What a beautiful day!',
          numOfLikes: 200,
          numOfComments: 42,
          numOfShares: 5,
          profileImagePath: 'assets/images/owl.jpg',
          postImagePath: 'assets/images/sunnyday.jpg',
          date: 'December 2',
        ),
      ],
    );
  }
}

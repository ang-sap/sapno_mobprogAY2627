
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
          postContent: 'Kamusta!',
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
          numOfLikes: 250,
          numOfComments: 42,
          numOfShares: 5,
          hasImage: true,
          profileImagePath: 'assets/images/owl.jpg',
          postImagePath: 'assets/images/sunnyday.jpg',
          date: 'December 3',
        ),
        NewsFeedCard(
          userName: 'Khloe Balallo',
          postContent: 'Enjoying my day!',
          numOfLikes: 150,
          numOfComments: 20,
          numOfShares: 3,
          date: 'December 4',
        ),
        NewsFeedCard(
          userName: 'Roselle Garcera',
          postContent: 'Learning Flutter one widget at a time.',
          numOfLikes: 180,
          numOfComments: 25,
          numOfShares: 4,
          hasImage: true,
          date: 'December 5',
        ),
        NewsFeedCard(
          userName: 'Karel Santos',
          postContent: 'Another productive day!',
          numOfLikes: 90,
          numOfComments: 12,
          numOfShares: 1,
          date: 'December 6',
        ),
        NewsFeedCard(
          userName: 'Angela Sapno',
          postContent: 'A little progress every day.',
          numOfLikes: 300,
          numOfComments: 55,
          numOfShares: 8,
          hasImage: true,
          postImagePath: 'assets/images/sunnyday.jpg',
          date: 'December 7',
        ),
        NewsFeedCard(
          userName: 'Khloe Balallo',
          postContent: 'Working on our new project!',
          numOfLikes: 120,
          numOfComments: 18,
          numOfShares: 2,
          date: 'December 8',
        ),
        NewsFeedCard(
          userName: 'Roselle Garcera',
          postContent: 'Keep going, we are getting there!',
          numOfLikes: 220,
          numOfComments: 30,
          numOfShares: 6,
          hasImage: true,
          date: 'December 9',
        ),
        NewsFeedCard(
          userName: 'Karel Santos',
          postContent: 'Have a wonderful day, everyone!',
          numOfLikes: 175,
          numOfComments: 22,
          numOfShares: 4,
          date: 'December 10',
        ),
        NewsFeedCard(
          userName: 'Angela Sapno',
          postContent: 'Making every moment count!',
          numOfLikes: 135,
          numOfComments: 16,
          numOfShares: 3,
          date: 'December 11',
        ),
        NewsFeedCard(
          userName: 'Khloe Balallo',
          postContent: 'Good things take time.',
          numOfLikes: 280,
          numOfComments: 35,
          numOfShares: 7,
          hasImage: true,
          postImagePath: 'assets/images/sunnyday.jpg',
          date: 'December 12',
        ),
        NewsFeedCard(
          userName: 'Roselle Garcera',
          postContent: 'Creating memories with good people.',
          numOfLikes: 195,
          numOfComments: 28,
          numOfShares: 4,
          date: 'December 13',
        ),
      ],
    );
  }
}

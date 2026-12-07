
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView(
        children: const [
          CustomInformation(
            name: 'Angela Sapno',
            post: 'What a beautiful day!',
            description: 'Liked your post.',
            imageUrl: 'assets/images/owl.jpg',
          ),
          Divider(),
          CustomInformation(
            name: 'Karel Santos',
            post: 'Kicking off the holiday season!',
            description: 'Commented on your post.',
            imageUrl: 'https://picsum.photos/id/1005/200/200',
          ),
          Divider(),
          CustomInformation(
            name: 'Khloe Balallo',
            post: 'Enjoying my day!',
            description: 'Liked your photo.',
            imageUrl: 'https://picsum.photos/id/1011/200/200',
          ),
          Divider(),
          CustomInformation(
            name: 'Roselle Garcera',
            post: 'Learning Flutter!',
            description: 'Shared your post.',
            imageUrl: 'assets/images/sunnyday.jpg',
          ),
          Divider(),
          CustomInformation(
            name: 'Angela Sapno',
            post: 'A little progress every day.',
            description: 'Commented: Keep it up!',
            imageUrl: 'assets/images/owl.jpg',
          ),
          Divider(),
          CustomInformation(
            name: 'Karel Santos',
            post: 'Another productive day!',
            description: 'Liked your post.',
            imageUrl: 'https://picsum.photos/id/1005/200/200',
          ),
          Divider(),
          CustomInformation(
            name: 'Khloe Balallo',
            post: 'Working on our new project!',
            description: 'Commented on your post.',
            imageUrl: 'https://picsum.photos/id/1011/200/200',
          ),
          Divider(),
          CustomInformation(
            name: 'Roselle Garcera',
            post: 'Keep going, we are getting there!',
            description: 'Liked your post.',
            imageUrl: 'assets/images/sunnyday.jpg',
          ),
          Divider(),
          CustomInformation(
            name: 'Angela Sapno',
            post: 'Kamusta!',
            description: 'Shared your post.',
            imageUrl: 'assets/images/owl.jpg',
          ),
          Divider(),
          CustomInformation(
            name: 'Karel Santos',
            post: 'Have a wonderful day!',
            description: 'Commented on your post.',
            imageUrl: 'https://picsum.photos/id/1005/200/200',
          ),
          Divider(),
          CustomInformation(
            name: 'Khloe Balallo',
            post: 'Enjoying the weekend!',
            description: 'Liked your photo.',
            imageUrl: 'https://picsum.photos/id/1011/200/200',
          ),
          Divider(),
          CustomInformation(
            name: 'Roselle Garcera',
            post: 'Flutter development is fun!',
            description: 'Commented: Nice work!',
            imageUrl: 'assets/images/sunnyday.jpg',
          ),
          Divider(),
          CustomInformation(
            name: 'Angela Sapno',
            post: 'Beautiful memories!',
            description: 'Liked your post.',
            imageUrl: 'assets/images/owl.jpg',
          ),
          Divider(),
          CustomInformation(
            name: 'Karel Santos',
            post: 'New beginnings!',
            description: 'Shared your photo.',
            imageUrl: 'https://picsum.photos/id/1005/200/200',
          ),
          Divider(),
          CustomInformation(
            name: 'Khloe Balallo',
            post: 'Another day, another adventure!',
            description: 'Commented on your post.',
            imageUrl: 'https://picsum.photos/id/1011/200/200',
          ),
          Divider(),
          CustomInformation(
            name: 'Roselle Garcera',
            post: 'Keep learning and growing!',
            description: 'Liked your post.',
            imageUrl: 'assets/images/sunnyday.jpg',
          ),
          Divider(),
          CustomInformation(
            name: 'Angela Sapno',
            post: 'Good vibes today!',
            description: 'Commented: Love this!',
            imageUrl: 'assets/images/owl.jpg',
          ),
          Divider(),
          CustomInformation(
            name: 'Karel Santos',
            post: 'Stay positive!',
            description: 'Liked your photo.',
            imageUrl: 'https://picsum.photos/id/1005/200/200',
          ),
          Divider(),
          CustomInformation(
            name: 'Khloe Balallo',
            post: 'Making new memories!',
            description: 'Shared your post.',
            imageUrl: 'https://picsum.photos/id/1011/200/200',
          ),
          Divider(),
          CustomInformation(
            name: 'Roselle Garcera',
            post: 'Have a great day!',
            description: 'Liked your photo.',
            imageUrl: 'assets/images/sunnyday.jpg',
          ),
          Divider(),
        ],
      ),
    );
  }
}

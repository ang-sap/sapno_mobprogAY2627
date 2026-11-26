import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/notification.dart' as notif;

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
          notif.Notification(
            name: 'Angela Sapno',
            post: 'What a beautiful day!',
            description: 'Liked your post.',
          ),
          Divider(),
          notif.Notification(
            name: 'Karel Santos',
            post: 'Kicking off the holiday season!',
            description: 'Commented on your post.',
          ),
          Divider(),
          notif.Notification(
            name: 'Khloe Balallo',
            post: 'Enjoying my day!',
            description: 'Liked your photo.',
          ),
          Divider(),
          notif.Notification(
            name: 'Roselle Garcera',
            post: 'Learning Flutter!',
            description: 'Shared your post.',
          ),
          Divider(),
          notif.Notification(
            name: 'Angela Sapno',
            post: 'A little progress every day.',
            description: 'Commented: Keep it up!',
          ),
          Divider(),
          notif.Notification(
            name: 'Karel Santos',
            post: 'Another productive day!',
            description: 'Liked your post.',
          ),
          Divider(),
          notif.Notification(
            name: 'Khloe Balallo',
            post: 'Working on our new project!',
            description: 'Commented on your post.',
          ),
          Divider(),
          notif.Notification(
            name: 'Roselle Garcera',
            post: 'Keep going, we are getting there!',
            description: 'Liked your post.',
          ),
          Divider(),
          notif.Notification(
            name: 'Angela Sapno',
            post: 'Kamusta!',
            description: 'Shared your post.',
          ),
          Divider(),
          notif.Notification(
            name: 'Karel Santos',
            post: 'Have a wonderful day!',
            description: 'Commented on your post.',
          ),
          Divider(),
          notif.Notification(
            name: 'Khloe Balallo',
            post: 'Enjoying the weekend!',
            description: 'Liked your photo.',
          ),
          Divider(),
          notif.Notification(
            name: 'Roselle Garcera',
            post: 'Flutter development is fun!',
            description: 'Commented: Nice work!',
          ),
          Divider(),
          notif.Notification(
            name: 'Angela Sapno',
            post: 'Beautiful memories!',
            description: 'Liked your post.',
          ),
          Divider(),
          notif.Notification(
            name: 'Karel Santos',
            post: 'New beginnings!',
            description: 'Shared your photo.',
          ),
          Divider(),
          notif.Notification(
            name: 'Khloe Balallo',
            post: 'Another day, another adventure!',
            description: 'Commented on your post.',
          ),
          Divider(),
          notif.Notification(
            name: 'Roselle Garcera',
            post: 'Keep learning and growing!',
            description: 'Liked your post.',
          ),
          Divider(),
          notif.Notification(
            name: 'Angela Sapno',
            post: 'Good vibes today!',
            description: 'Commented: Love this!',
          ),
          Divider(),
          notif.Notification(
            name: 'Karel Santos',
            post: 'Stay positive!',
            description: 'Liked your photo.',
          ),
          Divider(),
          notif.Notification(
            name: 'Khloe Balallo',
            post: 'Making new memories!',
            description: 'Shared your post.',
          ),
          Divider(),
          notif.Notification(
            name: 'Roselle Garcera',
            post: 'Have a great day!',
            description: 'Liked your photo.',
          ),
          Divider(),
        ],
      ),
    );
  }
}

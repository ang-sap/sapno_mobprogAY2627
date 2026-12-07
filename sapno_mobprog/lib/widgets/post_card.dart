
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final int numOfComments;
  final int numOfShares;
  final bool hasImage;
  final String? profileImagePath;
  final String? postImagePath;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.numOfShares = 0,
    this.hasImage = false,
    this.profileImagePath,
    this.postImagePath,
    required this.date,
  });

  ImageProvider? _getImageProvider(String? path) {
    final imagePath = path?.trim() ?? '';

    if (imagePath.isEmpty) {
      return null;
    }

    final uri = Uri.tryParse(imagePath);

    if (uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https')) {
      return NetworkImage(imagePath);
    }

    return AssetImage(imagePath);
  }

  Widget _avatarFallback() {
    return CircleAvatar(
      radius: ScreenUtil().setSp(13),
      backgroundColor: Colors.grey[200],
      child: Icon(
        Icons.person,
        color: FB_DARK_PRIMARY,
        size: ScreenUtil().setSp(19),
      ),
    );
  }

  Widget buildAvatar() {
    final imageProvider = _getImageProvider(profileImagePath);

    if (imageProvider == null) {
      return _avatarFallback();
    }

    return ClipOval(
      child: Image(
        image: imageProvider,
        width: ScreenUtil().setSp(26),
        height: ScreenUtil().setSp(26),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _avatarFallback();
        },
      ),
    );
  }

  Widget _imageFallback() {
    return Container(
      width: double.infinity,
      height: ScreenUtil().setHeight(220),
      color: Colors.grey[200],
      child: const Center(
        child: Icon(
          Icons.image_outlined,
          size: 45,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _buildPostImage() {
    final imageProvider = _getImageProvider(postImagePath);

    if (imageProvider == null) {
      return _imageFallback();
    }

    return Image(
      image: imageProvider,
      width: double.infinity,
      height: ScreenUtil().setHeight(220),
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return _imageFallback();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(7),
        vertical: ScreenUtil().setHeight(4),
      ),
      color: const Color(0xFFFAF6FA),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(
          color: Color(0xFFE3DCE6),
          width: 0.8,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(8)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                buildAvatar(),
                SizedBox(width: ScreenUtil().setWidth(6)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: ScreenUtil().setSp(13),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text: date,
                        fontSize: ScreenUtil().setSp(10),
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.more_horiz,
                  color: Colors.black,
                  size: ScreenUtil().setSp(19),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(11),
              color: Colors.black,
            ),
            if (hasImage || (postImagePath?.trim().isNotEmpty ?? false)) ...[
              SizedBox(height: ScreenUtil().setHeight(8)),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: _buildPostImage(),
              ),
            ],
            SizedBox(height: ScreenUtil().setHeight(8)),
            Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size(
                        0,
                        ScreenUtil().setHeight(30),
                      ),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      foregroundColor: FB_PRIMARY,
                    ),
                    icon: Icon(
                      Icons.thumb_up,
                      size: ScreenUtil().setSp(17),
                    ),
                    label: Text(
                      numOfLikes.toString(),
                      style: TextStyle(
                        fontSize: ScreenUtil().setSp(10),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size(
                        0,
                        ScreenUtil().setHeight(30),
                      ),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      foregroundColor: FB_PRIMARY,
                    ),
                    icon: Icon(
                      Icons.comment,
                      size: ScreenUtil().setSp(17),
                    ),
                    label: Text(
                      'Comment',
                      style: TextStyle(
                        fontSize: ScreenUtil().setSp(10),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size(
                        0,
                        ScreenUtil().setHeight(30),
                      ),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      foregroundColor: FB_PRIMARY,
                    ),
                    icon: Icon(
                      Icons.share,
                      size: ScreenUtil().setSp(17),
                    ),
                    label: Text(
                      'Share',
                      style: TextStyle(
                        fontSize: ScreenUtil().setSp(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(3)),
            Row(
              children: [
                buildAvatar(),
                SizedBox(width: ScreenUtil().setWidth(7)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setWidth(10),
                      vertical: ScreenUtil().setHeight(7),
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(10),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(7)),
            CustomText(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(11),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}

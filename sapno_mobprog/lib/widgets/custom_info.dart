
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;

  Widget _buildFallback() {
    return Icon(
      Icons.person,
      size: ScreenUtil().setSp(50),
      color: Colors.grey,
    );
  }

  Widget _buildLeading() {
    if (icon != null) {
      return icon!;
    }

    final path = imageUrl?.trim() ?? '';

    if (path.isEmpty) {
      return _buildFallback();
    }

    final uri = Uri.tryParse(path);
    final isNetworkImage = uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https');

    return Image(
      image: isNetworkImage ? NetworkImage(path) : AssetImage(path),
      width: ScreenUtil().setSp(50),
      height: ScreenUtil().setSp(50),
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return _buildFallback();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          _buildLeading(),
          SizedBox(
            width: ScreenUtil().setWidth(10),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}

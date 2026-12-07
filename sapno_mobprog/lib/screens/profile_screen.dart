
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';
import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final String profileName = 'Angela Sapno';

  final String coverImage =
      'https://images.unsplash.com/photo-1760278041778-40612e21b766?auto=format&fit=crop&w=1200&q=85';

  final String profileImage =
      'https://images.unsplash.com/photo-1755436613093-10e44e9e86a4?auto=format&fit=crop&w=600&q=85';

  final List<String> photos = [
    'https://images.unsplash.com/photo-1755436613093-10e44e9e86a4?auto=format&fit=crop&w=900&q=85',
    'https://images.unsplash.com/photo-1760278041778-40612e21b766?auto=format&fit=crop&w=900&q=85',
    'https://assets.st-note.com/production/uploads/images/234454696/rectangle_large_type_2_2b7c3a3bfc08169f3d17436bdadfbe92.jpg?fit=bounds&quality=85&width=1280',
    'https://soundreviewhub.com/wp-content/uploads/2025/06/home_theater_streaming_setup_25h8s.jpg',
    'https://images.unsplash.com/photo-1732057226198-0711f1cfb512?auto=format&fit=crop&w=900&q=85',
    'https://images.unsplash.com/photo-1588672455574-c4d93ec7e525?auto=format&fit=crop&w=900&q=85',
    'https://row.hyperx.com/cdn/shop/files/kf-7-hyperx-cloud-flight-ps5_720x.jpg?v=1645820211',
    'https://i.pinimg.com/originals/66/71/46/66714631575929ab8a18ebfe36e85d66.jpg',
  ];

  ImageProvider? _getImageProvider(String path) {
    final imagePath = path.trim();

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

  Widget _buildCoverImage() {
    final imageProvider = _getImageProvider(coverImage);

    if (imageProvider == null) {
      return Container(
        height: 200,
        color: Colors.grey[300],
      );
    }

    return Image(
      image: imageProvider,
      height: 200,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: 200,
          color: Colors.grey[300],
          child: const Center(
            child: Icon(Icons.image, size: 40, color: Colors.grey),
          ),
        );
      },
    );
  }

  Widget _buildProfileImage() {
    final imageProvider = _getImageProvider(profileImage);

    if (imageProvider == null) {
      return CircleAvatar(
        radius: 50,
        backgroundColor: Colors.grey[300],
        child: const Icon(Icons.person, size: 50, color: Colors.grey),
      );
    }

    return CircleAvatar(
      radius: 50,
      backgroundColor: Colors.grey[300],
      child: ClipOval(
        child: Image(
          image: imageProvider,
          width: 100,
          height: 100,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(
              Icons.person,
              size: 50,
              color: Colors.grey,
            );
          },
        ),
      ),
    );
  }

  Widget _buildPhoto(String path) {
    final imageProvider = _getImageProvider(path);

    if (imageProvider == null) {
      return Container(
        color: Colors.grey[200],
        child: const Center(
          child: Icon(Icons.image_outlined, color: Colors.grey),
        ),
      );
    }

    return Image(
      image: imageProvider,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey[200],
          child: const Center(
            child: Icon(Icons.broken_image, color: Colors.grey),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  _buildCoverImage(),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        _buildProfileImage(),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: profileName,
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: '1.2K',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '450',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: 'Follow',
                          onPressed: () {},
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(
                  children: [
                    _posts(),
                    _about(),
                    _photos(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: profileName,
          postContent: 'Kamusta!',
          numOfLikes: 100,
          numOfComments: 10,
          numOfShares: 2,
          date: 'October 11',
          profileImagePath: profileImage,
        ),
        PostCard(
          userName: profileName,
          postContent: 'A little series and popcorn kind of night.',
          numOfLikes: 200,
          numOfComments: 20,
          numOfShares: 5,
          date: 'October 11',
          postImagePath:
              'https://images.unsplash.com/photo-1732057226198-0711f1cfb512?auto=format&fit=crop&w=900&q=85',
          profileImagePath: profileImage,
        ),
        PostCard(
          userName: profileName,
          postContent: 'A little gaming break after a long day.',
          numOfLikes: 100,
          numOfComments: 15,
          numOfShares: 3,
          date: 'October 11',
          postImagePath:
              'https://images.unsplash.com/photo-1755436613093-10e44e9e86a4?auto=format&fit=crop&w=900&q=85',
          profileImagePath: profileImage,
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Studies',
          post: 'National University Manila',
          description: 'BSIT - Mobile and Web Applications',
          imageUrl: 'assets/images/NUCCITLogo_Black.png',
        ),
        CustomInformation(
          name: 'Based in',
          post: 'Manila, Philippines',
          description: 'Philippines',
          icon: Icon(
            Icons.location_on,
            size: ScreenUtil().setSp(35),
          ),
        ),
        CustomInformation(
          name: 'Interested in',
          post: 'Technology and Programming',
          description: 'Mobile App Development',
          icon: Icon(
            Icons.computer,
            size: ScreenUtil().setSp(35),
          ),
        ),
        CustomInformation(
          name: 'Gaming',
          post: 'Casual and Competitive Games',
          description: 'Gaming is my favorite way to unwind',
          icon: Icon(
            Icons.sports_esports,
            size: ScreenUtil().setSp(35),
          ),
        ),
        CustomInformation(
          name: 'Series and Movies',
          post: 'TV Shows and Movie Nights',
          description: 'Always up for a good series',
          icon: Icon(
            Icons.movie,
            size: ScreenUtil().setSp(35),
          ),
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: photos.map((photo) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: _buildPhoto(photo),
        );
      }).toList(),
    );
  }
}

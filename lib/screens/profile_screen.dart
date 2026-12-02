import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jamandre_mobprog/constants.dart';
import 'package:jamandre_mobprog/widgets/custom_button.dart';
import 'package:jamandre_mobprog/widgets/custom_info.dart';
import 'package:jamandre_mobprog/widgets/custom_text.dart';
import 'package:jamandre_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: imageFrom(profileCover) == null
                          ? null
                          : DecorationImage(
                              image: imageFrom(profileCover)!,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundColor: fbLightPrimary,
                          backgroundImage: imageFrom(profileAvatar),
                          child: imageFrom(profileAvatar) == null
                              ? const Icon(
                                  Icons.person,
                                  size: 50,
                                  color: Colors.white,
                                )
                              : null,
                        ),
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
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: numOfFollowers,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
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
                          text: numOfFollowing,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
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
                          buttonName: "Follow",
                          buttonType: 'elevated',
                          onPressed: () {
                            // Handle follow button press
                          },
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: "Message",
                          onPressed: () {
                            // Handle message button press
                          },
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbDarkPrimary,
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
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return const Column(
      children: [
        PostCard(
          userName: profileName,
          postContent: 'Lab Activity 3 done: profile screen with Posts, About and Photos tabs!',
          date: 'Today at 8:40 AM',
          numOfLikes: 128,
          avatarPath: profileAvatar,
          hasImage: true,
          imagePath: 'https://picsum.photos/seed/carlos_post1/600/400',
        ),
        PostCard(
          userName: profileName,
          postContent: 'Reusing widgets across screens saves so much code.',
          date: 'Yesterday at 9:15 PM',
          numOfLikes: 64,
          avatarPath: profileAvatar,
        ),
        PostCard(
          userName: profileName,
          postContent: 'Throwback with the Avengers crew.',
          date: 'November 29',
          numOfLikes: 210,
          avatarPath: profileAvatar,
          hasImage: true,
          imagePath: 'assets/images/iron man bombing.jpg',
        ),
      ],
    );
  }

  // TODO: replace with your own details
  static const _aboutItems = [
    (
      'Studies',
      'BS Information Technology',
      'Mobile Programming, AY 2026-2027',
      Icons.school,
    ),
    ('Lives in', 'Philippines', 'Current city', Icons.home),
    (
      'Works on',
      'Flutter apps',
      'Building Duskbook for lab activities',
      Icons.work,
    ),
    ('Hobbies', 'Coding and gaming', 'Likes Marvel movies', Icons.favorite),
  ];

  Widget _about() {
    return Column(
      children: [
        for (final (name, post, description, icon) in _aboutItems)
          CustomInfo(
            name: name,
            post: post,
            description: description,
            fallbackIcon: icon,
          ),
      ],
    );
  }

  static const _photoPaths = [
    'assets/images/iron man bombing.jpg',
    'assets/images/steve rogers avatar.jpg',
    'assets/images/thor user avatar.jpg',
    'assets/images/iron man avatar.jpg',
    'https://picsum.photos/seed/carlos1/300/300',
    'https://picsum.photos/seed/carlos2/300/300',
    'https://picsum.photos/seed/carlos3/300/300',
    'https://picsum.photos/seed/carlos4/300/300',
    '',
  ];

  Widget _photos() {
    return GridView.builder(
      primary: false,
      padding: const EdgeInsets.all(10),
      itemCount: _photoPaths.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
      ),
      itemBuilder: (context, index) {
        final image = imageFrom(_photoPaths[index]);
        const fallback = ColoredBox(
          color: fbLightPrimary,
          child: Center(child: Icon(Icons.image, color: Colors.white)),
        );
        return ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: image == null
              ? fallback
              : Image(
                  image: image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => fallback,
                ),
        );
      },
    );
  }
}

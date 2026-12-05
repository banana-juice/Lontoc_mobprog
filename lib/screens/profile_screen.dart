import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lontoc_mobprog/constants.dart';
import 'package:lontoc_mobprog/widgets/custom_button.dart';
import 'package:lontoc_mobprog/widgets/custom_info.dart';
import 'package:lontoc_mobprog/widgets/custom_text.dart';
import 'package:lontoc_mobprog/widgets/post_card.dart';
import 'package:lontoc_mobprog/widgets/post_image.dart';
import 'package:lontoc_mobprog/widgets/user_avatar.dart';
import 'package:material_ui/material_ui.dart';

// Photos for the Photos tab. Each one can be an asset path or a network URL.
// The idol photos come from Wikimedia Commons; credits are in README.md.
const List<String> _photos = [
  'assets/images/minji.jpg',
  'https://picsum.photos/seed/photo1/400/400',
  'assets/images/jihyo.jpg',
  'assets/images/sakura.jpg',
  'https://picsum.photos/seed/photo2/400/400',
  'assets/images/chaewon.jpg',
  'assets/images/haerin.jpg',
  'https://picsum.photos/seed/photo3/400/400',
];

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Height of the tab content. The page scrolls as a whole, so the tabs get
  // a fixed height instead of their own scroll area.
  static const double _tabContentHeight = 2000;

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
                  // Cover photo (asset or network, grey box if it fails).
                  PostImage(
                    imagePath: profileCover,
                    height: 200,
                    borderRadius: 0,
                    alignment: Alignment.center,
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Falls back to the initials of the profile name.
                        const UserAvatar(
                          imagePath: profileAvatar,
                          userName: profileName,
                          radius: 50,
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
                          text: profileFollowers,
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
                          text: profileFollowing,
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
                          buttonName: 'Follow',
                          onPressed: () {
                            // Handle follow button press
                          },
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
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
                indicatorColor: appDark,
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
                height: ScreenUtil().setHeight(_tabContentHeight),
                child: TabBarView(
                  children: [_postsTab(), _aboutTab(), _photosTab()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Posts tab: the same PostCard widget as the newsfeed.
  Widget _postsTab() {
    final now = DateTime.now();
    return Column(
      children: [
        PostCard(
          userName: profileName,
          postContent:
              'Finished Laboratory Activity 3A! The profile now has Posts, '
              'About and Photos tabs 🎉',
          date: now.subtract(const Duration(minutes: 25)),
          numOfLikes: 48,
          numOfComments: 6,
          avatarImage: profileAvatar,
          currentUserAvatarImage: profileAvatar,
          imagePath: 'https://picsum.photos/seed/profile_post/800/500',
        ),
        PostCard(
          userName: profileName,
          postContent: 'Listening to NewJeans on repeat today 🐰',
          date: now.subtract(const Duration(days: 1)),
          numOfLikes: 120,
          numOfComments: 14,
          avatarImage: profileAvatar,
          currentUserAvatarImage: profileAvatar,
        ),
        PostCard(
          userName: profileName,
          postContent: 'Learning Flutter one widget at a time 💙',
          date: now.subtract(const Duration(days: 3)),
          numOfLikes: 87,
          numOfComments: 9,
          avatarImage: profileAvatar,
          currentUserAvatarImage: profileAvatar,
        ),
      ],
    );
  }

  // About tab: one CustomInfo row per detail.
  Widget _aboutTab() {
    return Column(
      children: const [
        CustomInfo(
          name: 'Works',
          post: 'Student',
          description: 'Learning Flutter in Mobile Programming',
          icon: Icons.work,
          atProfiles: true,
        ),
        CustomInfo(
          name: 'Education',
          post: 'College student',
          description: 'Taking Mobile Programming this semester',
          icon: Icons.school,
          atProfiles: true,
        ),
        CustomInfo(
          name: 'Hobbies',
          post: 'Listening to K-pop',
          description: 'Building apps and collecting idol photos',
          icon: Icons.music_note,
          atProfiles: true,
        ),
        CustomInfo(
          name: 'Favorite groups',
          post: 'NewJeans, aespa, TWICE',
          description: 'Also listens to LE SSERAFIM',
          icon: Icons.favorite,
          atProfiles: true,
        ),
      ],
    );
  }

  // Photos tab: a GridView with two columns.
  Widget _photosTab() {
    return GridView.builder(
      primary: false,
      padding: const EdgeInsets.all(20),
      itemCount: _photos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        // PostImage loads an asset or a network image and shows a
        // placeholder if the path is empty or the image fails.
        return PostImage(imagePath: _photos[index], height: double.infinity);
      },
    );
  }
}

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lontoc_mobprog/constants.dart';
import 'package:lontoc_mobprog/screens/detail_screen.dart';
import 'package:lontoc_mobprog/widgets/custom_text.dart';
import 'package:lontoc_mobprog/widgets/post_card.dart';
import 'package:lontoc_mobprog/widgets/user_avatar.dart';
import 'package:material_ui/material_ui.dart';

/// One row of information: a picture, a title ([name]), a middle line
/// ([post]) and a small italic line ([description]).
///
/// The picture is [avatarImage] (an asset path or a network URL) or, when
/// [icon] is given, that icon. With no picture a person icon is shown.
///
/// Tapping a row opens the [DetailScreen] of the post it describes (built
/// from [date], [numOfLikes], [postContent] and [imageUrl]). A row that is
/// not a post, such as the About tab of the profile, sets [atProfiles] so
/// that nothing opens.
///
/// It is used for the notification list and for the About tab of the
/// profile. Formerly `NotificationCard` (notification.dart).
class CustomInfo extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? avatarImage;
  final IconData? icon;
  final VoidCallback? onTap;

  // Details of the post, shown on the DetailScreen.
  final DateTime? date;
  final int numOfLikes;
  final String? postContent; // the text of the post; defaults to [post]
  final String imageUrl;
  final String? photoCredit;
  final bool atProfiles;

  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.icon,
    this.onTap,
    this.date,
    this.numOfLikes = 0,
    this.postContent,
    this.imageUrl = '',
    this.photoCredit,
    this.atProfiles = false,
  });

  void _onTap(BuildContext context) {
    final postDate = date;
    if (onTap != null) {
      onTap!();
    } else if (!atProfiles && postDate != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DetailScreen(
            userName: name,
            postContent: postContent ?? post,
            date: postDate,
            numOfLikes: numOfLikes,
            imageUrl: imageUrl,
            profileImageUrl: avatarImage ?? '',
            photoCredit: photoCredit,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _onTap(context),
      child: Container(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.black12)),
        ),
        child: Row(
          children: [
            if (icon != null)
              CircleAvatar(
                radius: ScreenUtil().setSp(20),
                backgroundColor: appTextLight,
                child: Icon(icon, color: appPrimary),
              )
            else
              UserAvatar(
                imagePath: avatarImage,
                userName: name,
                fallbackIcon: Icons.person,
              ),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(18),
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  CustomText(
                    text: post,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black87,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(11),
                    color: Colors.black87,
                    fontStyle: FontStyle.italic,
                  ),
                  if (date != null)
                    CustomText(
                      text: PostCard.formatDate(date!),
                      fontSize: ScreenUtil().setSp(10),
                      color: Colors.grey,
                    ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}

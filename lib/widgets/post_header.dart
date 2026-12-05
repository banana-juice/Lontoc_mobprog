import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lontoc_mobprog/widgets/custom_text.dart';
import 'package:lontoc_mobprog/widgets/post_card.dart';
import 'package:lontoc_mobprog/widgets/user_avatar.dart';
import 'package:material_ui/material_ui.dart';

/// The top row of a post: the avatar, the user name, the date with the
/// "public" icon, and the "more" icon.
///
/// Shared by [PostCard] (newsfeed) and `DetailScreen`, so both screens
/// show the author the same way.
class PostHeader extends StatelessWidget {
  final String userName;
  final DateTime date;
  final String? avatarImage;

  const PostHeader({
    super.key,
    required this.userName,
    required this.date,
    this.avatarImage,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        UserAvatar(imagePath: avatarImage, userName: userName),
        SizedBox(width: ScreenUtil().setWidth(10)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: userName,
              fontSize: ScreenUtil().setSp(15),
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomText(
                  text: PostCard.formatDate(date),
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey,
                ),
                SizedBox(width: ScreenUtil().setWidth(3)),
                Icon(
                  Icons.public,
                  color: Colors.grey,
                  size: ScreenUtil().setSp(15),
                ),
              ],
            ),
          ],
        ),
        const Spacer(),
        const Icon(Icons.more_horiz),
      ],
    );
  }
}

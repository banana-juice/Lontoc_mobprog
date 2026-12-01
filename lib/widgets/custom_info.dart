import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lontoc_mobprog/constants.dart';
import 'package:lontoc_mobprog/widgets/custom_text.dart';
import 'package:lontoc_mobprog/widgets/user_avatar.dart';
import 'package:material_ui/material_ui.dart';

/// One row of information: a picture, a title ([name]), a middle line
/// ([post]) and a small italic line ([description]).
///
/// The picture is [avatarImage] (an asset path or a network URL, with the
/// initials of [name] as a fallback) or, when [icon] is given, that icon.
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

  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {},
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
              UserAvatar(imagePath: avatarImage, userName: name),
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

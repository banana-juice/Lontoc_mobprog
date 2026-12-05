import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lontoc_mobprog/screens/detail_screen.dart';
import 'package:lontoc_mobprog/widgets/custom_text.dart';
import 'package:lontoc_mobprog/widgets/post_action_button.dart';
import 'package:lontoc_mobprog/widgets/post_header.dart';
import 'package:lontoc_mobprog/widgets/post_image.dart';
import 'package:lontoc_mobprog/widgets/user_avatar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

/// One post of the newsfeed. Tapping the card opens its [DetailScreen].
class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final DateTime date;
  final int? numOfLikes;
  final int? numOfComments;
  final String? imagePath;
  final String? avatarImage;
  final String? currentUserAvatarImage;
  final String? photoCredit;

  /// Shows a placeholder box when the post has no [imagePath] yet.
  final bool hasPlaceholder;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.numOfComments,
    this.imagePath,
    this.avatarImage,
    this.currentUserAvatarImage,
    this.photoCredit,
    this.hasPlaceholder = false,
  });

  @override
  State<PostCard> createState() => _PostCardState();

  static const List<String> _months = [
    'January', 'February', 'March', 'April', 'May', 'June', 'July', //
    'August', 'September', 'October', 'November', 'December',
  ];

  /// "25 minutes ago" for recent posts, "November 20, 2026" after a week.
  static String formatDate(DateTime date, {DateTime? now}) {
    final age = (now ?? DateTime.now()).difference(date);
    String ago(int n, String unit) => '$n $unit${n == 1 ? '' : 's'} ago';

    if (!age.isNegative) {
      if (age.inMinutes < 1) return 'Just now';
      if (age.inHours < 1) return ago(age.inMinutes, 'minute');
      if (age.inDays < 1) return ago(age.inHours, 'hour');
      if (age.inDays < 7) return ago(age.inDays, 'day');
    }
    return '${_months[date.month - 1]} ${date.day}, ${date.year}';
  }
}

class _PostCardState extends State<PostCard>
    with AutomaticKeepAliveClientMixin {
  // Remembers the like after the post is scrolled out of view.
  @override
  bool get wantKeepAlive => _like.isLiked;

  // Shared with the DetailScreen this card opens, so both stay in sync.
  late final LikeModel _like = LikeModel(likes: widget.numOfLikes ?? 0)
    ..addListener(updateKeepAlive);

  @override
  void dispose() {
    _like.dispose();
    super.dispose();
  }

  // An empty string counts as "no image", the same as null.
  bool get _hasImage =>
      widget.imagePath != null && widget.imagePath!.trim().isNotEmpty;
  bool get _hasCredit =>
      widget.photoCredit != null && widget.photoCredit!.trim().isNotEmpty;

  void _openDetail() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(
          userName: widget.userName,
          postContent: widget.postContent,
          date: widget.date,
          numOfLikes: widget.numOfLikes ?? 0,
          numOfComments: widget.numOfComments ?? 0,
          imageUrl: widget.imagePath ?? '',
          profileImageUrl: widget.avatarImage ?? '',
          photoCredit: widget.photoCredit,
          likeModel: _like,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final screenUtilSp = ScreenUtil().setSp(10);

    return ChangeNotifierProvider<LikeModel>.value(
      value: _like,
      child: Card(
        color: Colors.white,
        margin: EdgeInsets.all(screenUtilSp),
        // The whole card is clickable and opens the DetailScreen. The Like,
        // Comment and Share buttons inside still handle their own taps.
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: _openDetail,
          child: Padding(
            padding: EdgeInsets.all(screenUtilSp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PostHeader(
                  userName: widget.userName,
                  date: widget.date,
                  avatarImage: widget.avatarImage,
                ),
                SizedBox(height: ScreenUtil().setHeight(5)),
                // post Content
                CustomText(
                  text: widget.postContent,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                ),
                SizedBox(height: ScreenUtil().setHeight(5)),
                if (_hasImage)
                  PostImage(imagePath: widget.imagePath!)
                else if (widget.hasPlaceholder)
                  const PostPlaceholder(),
                if (_hasImage && _hasCredit)
                  Padding(
                    padding: EdgeInsets.only(
                      top: ScreenUtil().setHeight(3),
                      bottom: ScreenUtil().setHeight(5),
                    ),
                    child: CustomText(
                      text: widget.photoCredit!,
                      fontSize: ScreenUtil().setSp(9),
                      color: Colors.grey,
                      fontStyle: FontStyle.italic,
                    ),
                  ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const LikeButton(),
                    CommentButton(numOfComments: widget.numOfComments ?? 0),
                    PostActionButton(
                      icon: Icons.share,
                      label: 'Share',
                      onPressed: () {},
                    ),
                  ],
                ),
                Row(
                  children: [
                    UserAvatar(
                      imagePath: widget.currentUserAvatarImage,
                      userName: 'Me',
                      radius: 15,
                    ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.fromLTRB(
                          ScreenUtil().setWidth(10),
                          0,
                          0,
                          0,
                        ),
                        alignment: Alignment.centerLeft,
                        height: ScreenUtil().setHeight(25),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.all(
                            Radius.circular(ScreenUtil().setSp(10)),
                          ),
                        ),
                        child: CustomText(
                          text: 'Write a comment...',
                          fontSize: ScreenUtil().setSp(11),
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ScreenUtil().setHeight(10)),
                CustomText(
                  text: 'View all comments',
                  fontSize: ScreenUtil().setSp(12),
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

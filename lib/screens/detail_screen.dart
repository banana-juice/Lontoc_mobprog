import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lontoc_mobprog/constants.dart';
import 'package:lontoc_mobprog/widgets/custom_text.dart';
import 'package:lontoc_mobprog/widgets/post_action_button.dart';
import 'package:lontoc_mobprog/widgets/post_header.dart';
import 'package:lontoc_mobprog/widgets/post_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

/// Full view of one post. It opens when a [PostCard] or a notification
/// (`CustomInfo`) is tapped.
///
/// Layout: the photo on top, then the author, the post text and the
/// Like / Comment / Share row. An empty [imageUrl] hides the photo and an
/// empty [profileImageUrl] shows the initials.
///
/// The like button adds one to [numOfLikes] when it is pressed. Pass the
/// [likeModel] of a post card to keep the card and this screen in sync;
/// without it the screen counts the likes on its own.
class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.numOfComments = 0,
    this.imageUrl = '',
    this.profileImageUrl = '',
    this.photoCredit,
    this.likeModel,
  });

  final String userName;
  final String postContent;
  final DateTime date;
  final int numOfLikes;
  final int numOfComments;
  final String imageUrl;
  final String profileImageUrl;
  final String? photoCredit;
  final LikeModel? likeModel;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // A model passed in belongs to the caller; one made here is ours to dispose.
  late final LikeModel _likes =
      widget.likeModel ?? LikeModel(likes: widget.numOfLikes);

  bool get _hasImage => widget.imageUrl.trim().isNotEmpty;
  bool get _hasCredit =>
      widget.photoCredit != null && widget.photoCredit!.trim().isNotEmpty;

  @override
  void dispose() {
    if (widget.likeModel == null) _likes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sidePadding = EdgeInsets.symmetric(
      horizontal: ScreenUtil().setWidth(20),
    );

    return ChangeNotifierProvider<LikeModel>.value(
      value: _likes,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: appSurface,
          surfaceTintColor: Colors.transparent,
          title: Text(widget.userName),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_hasImage)
                PostImage(
                  imagePath: widget.imageUrl,
                  height: ScreenUtil().setHeight(320),
                  borderRadius: 0,
                ),
              if (_hasImage && _hasCredit)
                Padding(
                  padding: sidePadding.copyWith(top: ScreenUtil().setHeight(4)),
                  child: CustomText(
                    text: widget.photoCredit!,
                    fontSize: ScreenUtil().setSp(9),
                    color: Colors.grey,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Padding(
                padding: sidePadding,
                child: PostHeader(
                  userName: widget.userName,
                  date: widget.date,
                  avatarImage: widget.profileImageUrl,
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              Padding(
                padding: sidePadding,
                child: CustomText(
                  text: widget.postContent,
                  fontSize: ScreenUtil().setSp(14),
                  color: Colors.black,
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              const Divider(),
              Padding(
                padding: sidePadding,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const LikeButton(),
                    CommentButton(numOfComments: widget.numOfComments),
                    PostActionButton(
                      icon: Icons.share,
                      label: 'Share',
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

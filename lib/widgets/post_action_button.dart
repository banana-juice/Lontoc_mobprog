import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lontoc_mobprog/constants.dart';
import 'package:lontoc_mobprog/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

/// Reusable action button (icon + label) used for
/// Like / Comment / Share.
class PostActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onPressed;

  const PostActionButton({
    super.key,
    required this.icon,
    required this.label,
    this.color = appDark,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: color, size: ScreenUtil().setSp(18)),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: color,
      ),
    );
  }
}

/// The like state of one post: how many likes it has and whether the
/// current user liked it.
///
/// A post card and the detail screen opened from it share ONE model
/// (through `provider`), so liking on either screen updates the other.
class LikeModel extends ChangeNotifier {
  // Private named parameters: callers write LikeModel(likes: 10).
  LikeModel({this._likes = 0, this._isLiked = false});

  int _likes;
  bool _isLiked;

  int get likes => _likes;
  bool get isLiked => _isLiked;

  /// Like adds one, tapping again (unlike) takes it back.
  void toggle() {
    _isLiked = !_isLiked;
    _likes += _isLiked ? 1 : -1;
    notifyListeners();
  }
}

/// Like button. It reads the nearest [LikeModel] above it, shows the number
/// of likes and calls [LikeModel.toggle] when tapped.
class LikeButton extends StatelessWidget {
  const LikeButton({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<LikeModel>();
    return PostActionButton(
      icon: model.isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
      label: '${model.likes}',
      color: model.isLiked ? appPrimary : appDark,
      onPressed: model.toggle,
    );
  }
}

/// Comment button showing the number of comments.
class CommentButton extends StatelessWidget {
  final int numOfComments;
  final VoidCallback? onPressed;

  const CommentButton({super.key, this.numOfComments = 0, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return PostActionButton(
      icon: Icons.mode_comment_outlined,
      label: numOfComments > 0 ? '$numOfComments' : 'Comment',
      onPressed: onPressed ?? () {},
    );
  }
}

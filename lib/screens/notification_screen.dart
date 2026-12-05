import 'package:lontoc_mobprog/constants.dart';
import 'package:lontoc_mobprog/widgets/custom_info.dart';
import 'package:material_ui/material_ui.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const String _facebookAvatar =
      'https://api.dicebear.com/9.x/avataaars/png?seed=Facebook';
  static const String _facebookPost =
      'https://picsum.photos/seed/newsfeed_post/800/500';

  // Sample notifications (made up for this activity). Each one points to a
  // post: tapping it opens the DetailScreen with that post's photo, text,
  // date and likes. avatarImage can be an asset path or a network URL; with
  // no image a person icon is shown. An empty imageUrl means the post has no
  // photo.
  static List<CustomInfo> _buildNotifications(DateTime now) {
    return [
      CustomInfo(
        name: 'Kim Minji',
        avatarImage: 'assets/images/minji.jpg',
        post: 'Post: Good morning!',
        postContent: 'Good morning! Have a lovely day, everyone 🐻 #NewJeans',
        description: 'Shared a new post',
        date: now.subtract(const Duration(minutes: 25)),
        numOfLikes: 15200,
        imageUrl: 'assets/images/minji.jpg',
        photoCredit: minjiCredit,
      ),
      CustomInfo(
        name: 'Facebook Team',
        avatarImage: _facebookAvatar,
        post: 'Post: Welcome to Facebook',
        postContent: 'Photos on the newsfeed can come from the internet too 🌐',
        description: 'Posted a photo from the internet',
        date: now.subtract(const Duration(hours: 1)),
        numOfLikes: 2300,
        imageUrl: _facebookPost,
      ),
      CustomInfo(
        name: 'Karina',
        avatarImage: 'assets/images/karina.jpg',
        post: 'Post: Ready for the stage tonight!',
        postContent: 'Ready for the stage tonight! 💙 #aespa',
        description: 'Shared a new photo',
        date: now.subtract(const Duration(hours: 2)),
        numOfLikes: 12500,
        imageUrl: 'assets/images/karina.jpg',
        photoCredit: karinaCredit,
      ),
      CustomInfo(
        name: 'Park Jihyo',
        avatarImage: 'assets/images/jihyo.jpg',
        post: 'Post: Practice done!',
        postContent: 'Practice done! Thank you for waiting, ONCE 🍭 #TWICE',
        description: 'Shared a new post',
        date: now.subtract(const Duration(hours: 5)),
        numOfLikes: 18700,
        imageUrl: 'assets/images/jihyo.jpg',
        photoCredit: jihyoCredit,
      ),
      // No avatar and no photo: a person icon, and a detail without a photo.
      CustomInfo(
        name: 'Anonymous Fan',
        avatarImage: '',
        post: 'Post: Hello everyone!',
        postContent:
            'No profile photo and no picture, and the post still fits.',
        description: 'Commented on your post',
        date: now.subtract(const Duration(hours: 8)),
        numOfLikes: 340,
      ),
      CustomInfo(
        name: 'Kang Haerin',
        avatarImage: 'assets/images/haerin.jpg',
        post: 'Post: Found a cute cat',
        postContent: 'Found a cute cat on the way home 🐱',
        description: 'Added a new update',
        date: now.subtract(const Duration(days: 1)),
        numOfLikes: 14300,
      ),
      CustomInfo(
        name: 'Sakura Miyawaki',
        avatarImage: 'assets/images/sakura.jpg',
        post: 'Post: New crochet project',
        postContent: 'Finished a new crochet project today 🧶 #LESSERAFIM',
        description: 'Added a new update',
        date: now.subtract(const Duration(days: 3)),
        numOfLikes: 11800,
        imageUrl: 'assets/images/sakura.jpg',
        photoCredit: sakuraCredit,
      ),
      CustomInfo(
        name: 'Kim Chaewon',
        avatarImage: 'assets/images/chaewon.jpg',
        post: 'Post: See you at the next show!',
        postContent: 'See you at the next show! Stay healthy 🤍 #FEARNOT',
        description: 'Mentioned FEARNOT in a post',
        date: DateTime(2026, 11, 18),
        numOfLikes: 13400,
      ),
      CustomInfo(
        name: 'Winter',
        avatarImage: 'assets/images/winter.jpg',
        post: 'Post: Winter is here',
        postContent: 'Winter is here ❄️ Thank you for always being with us!',
        description: 'Shared a new photo',
        date: DateTime(2026, 11, 15),
        numOfLikes: 9800,
        imageUrl: 'assets/images/winter_post.jpg',
        photoCredit: winterCredit,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final notifications = _buildNotifications(DateTime.now());
    // Material gives the tap ripple a white surface to draw on.
    return Material(
      color: Colors.white,
      child: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) => notifications[index],
      ),
    );
  }
}

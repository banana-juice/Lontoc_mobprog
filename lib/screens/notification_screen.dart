import 'package:lontoc_mobprog/widgets/custom_info.dart';
import 'package:material_ui/material_ui.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // Sample notifications (made up for this activity). avatarImage can be an
  // asset path or a network URL; if it is empty, the initials are shown.
  static const List<CustomInfo> _notifications = [
    CustomInfo(
      name: 'Kim Minji',
      avatarImage: 'assets/images/minji.jpg',
      post: 'Post: Good morning!',
      description: 'Shared a new post',
    ),
    CustomInfo(
      name: 'Facebook Team',
      avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Facebook',
      post: 'Post: Welcome to Facebook',
      description: 'Posted a photo from the internet',
    ),
    CustomInfo(
      name: 'Park Jihyo',
      avatarImage: 'assets/images/jihyo.jpg',
      post: 'Post: Practice done!',
      description: 'Shared a new post',
    ),
    CustomInfo(
      name: 'Kang Haerin',
      avatarImage: 'assets/images/haerin.jpg',
      post: 'Post: Found a cute cat',
      description: 'Added a new update',
    ),
    CustomInfo(
      name: 'Anonymous Fan',
      avatarImage: '',
      post: 'Post: Hello everyone!',
      description: 'Commented on your post',
    ),
    CustomInfo(
      name: 'Sakura Miyawaki',
      avatarImage: 'assets/images/sakura.jpg',
      post: 'Post: New crochet project',
      description: 'Added a new update',
    ),
    CustomInfo(
      name: 'Kim Chaewon',
      avatarImage: 'assets/images/chaewon.jpg',
      post: 'Post: See you at the next show!',
      description: 'Mentioned FEARNOT in a post',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Material gives the tap ripple a white surface to draw on.
    return Material(
      color: Colors.white,
      child: ListView.builder(
        itemCount: _notifications.length,
        itemBuilder: (context, index) => _notifications[index],
      ),
    );
  }
}

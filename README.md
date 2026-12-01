# Lontoc_mobprog

A Facebook-style app of K-pop idols, built with Flutter for Mobile Programming. The posts and notifications are made-up sample data for a class activity.

Repository: <https://github.com/banana-juice/Lontoc_mobprog>

- [Branches](#branches)
- [Laboratory Activity 3A: Profile Screen and Reusable Widgets](#laboratory-activity-3a-profile-screen-and-reusable-widgets)
- [Laboratory Activity 2A: List Widgets](#laboratory-activity-2a-list-widgets)
- [Laboratory Activity 1A: File Structuring | Design Pattern](#laboratory-activity-1a-file-structuring--design-pattern)
- [Photo credits](#photo-credits)

## Branches

Each laboratory activity has its own branch, and `main` has the latest work.

| Branch | Activity |
| --- | --- |
| `lontoc_laboratory_1A` | Laboratory Activity 1A: File Structuring and Design Pattern |
| `lontoc_laboratory_2A` | Laboratory Activity 2A: List Widgets |
| `lontoc_laboratory_3A` | Laboratory Activity 3A: Profile Screen and Reusable Widgets |

## Laboratory Activity 3A: Profile Screen and Reusable Widgets

Branch: `lontoc_laboratory_3A`

### File structure

Two files were added (`custom_button.dart` is new and `profile_screen.dart` was rebuilt) and two were renamed: `newsfeed_card.dart` became `post_card.dart` (`NewsfeedCard` is now `PostCard`), and `notification.dart` became `custom_info.dart` (`NotificationCard` is now `CustomInfo`).

```text
lib/
├── screens/
│   ├── home_screen.dart
│   ├── newsfeed_screen.dart
│   ├── notification_screen.dart
│   ├── idols_screen.dart
│   └── profile_screen.dart
├── widgets/
│   ├── custom_button.dart
│   ├── custom_info.dart
│   ├── custom_text.dart
│   ├── post_action_button.dart
│   ├── post_card.dart
│   ├── post_image.dart
│   └── user_avatar.dart
├── constants.dart
└── main.dart
```

### Screenshots

The screenshots were taken from a web build of the app in a 412 x 715 phone-sized Chrome window. The same code runs on a phone or an emulator.

#### Before enhancement (the replicated snippet)

| Posts | About | Photos |
| --- | --- | --- |
| <img src="screenshots/lab3a/before/01_posts.png" width="200" alt="Profile, Posts tab, before enhancement"> | <img src="screenshots/lab3a/before/02_about.png" width="200" alt="Profile, About tab, before enhancement"> | <img src="screenshots/lab3a/before/03_photos.png" width="200" alt="Profile, Photos tab, before enhancement"> |

#### After enhancement

| Posts | About | Photos |
| --- | --- | --- |
| <img src="screenshots/lab3a/after/01_posts.png" width="200" alt="Profile, Posts tab, after enhancement"> | <img src="screenshots/lab3a/after/02_about.png" width="200" alt="Profile, About tab, after enhancement"> | <img src="screenshots/lab3a/after/03_photos.png" width="200" alt="Profile, Photos tab, after enhancement"> |

| Notifications | Newsfeed, network image | Newsfeed, empty values |
| --- | --- | --- |
| <img src="screenshots/lab3a/after/04_notifications.png" width="200" alt="Notifications with a network avatar and an empty avatar"> | <img src="screenshots/lab3a/after/05_newsfeed_network_post.png" width="200" alt="Newsfeed post with a network avatar and photo"> | <img src="screenshots/lab3a/after/06_newsfeed_empty_values.png" width="200" alt="Newsfeed post with an empty avatar and an empty image"> |

### Laboratory Discussion

**Question:** Discuss how you integrate the widgets to another screen. What are the challenges that you've encountered and how did you address them?

#### How I integrated the widgets into the profile screen

The widgets were first written for the newsfeed and notification screens. The profile screen only imports them and passes data, so no widget was copied.

| Widget | Where it is reused on the profile screen |
| --- | --- |
| `PostCard` (was `NewsfeedCard`) | The Posts tab. Each wall post is one `PostCard`. |
| `CustomInfo` (was `NotificationCard`) | The About tab. Each row (Works, Education, Hobbies, Favorite groups) is one `CustomInfo`. |
| `CustomButton` (new) | The Follow and Message buttons. |
| `UserAvatar` | The profile picture. |
| `PostImage` | The cover photo and every tile of the Photos grid. |
| `CustomText` | All of the text. |

1. **Import, then use.** A screen imports a widget by its package path and builds it like any other widget:

```dart
import 'package:lontoc_mobprog/widgets/post_card.dart';

PostCard(
  userName: profileName,
  postContent: 'Learning Flutter one widget at a time 💙',
  date: now.subtract(const Duration(days: 3)),
  numOfLikes: 87,
  avatarImage: profileAvatar,
),
```

2. **The tabs return widgets.** `DefaultTabController` wraps a `TabBar` and a `TabBarView`. The three tab bodies are methods (`_postsTab()`, `_aboutTab()`, `_photosTab()`) that return a `Column` of reusable widgets, or a `GridView` for the photos.
3. **Shared data lives in `constants.dart`.** The profile name, the followers and following counts, the avatar and the cover are defined once (`profileName`, `profileFollowers`, `profileFollowing`, `profileAvatar`, `profileCover`). The AppBar title in `HomeScreen`, the profile header and the profile posts all read the same values, so changing the name in one place changes it everywhere.
4. **Widgets take only what they need.** `PostCard` and `CustomInfo` take plain values (strings, numbers, a `DateTime`, an image path), so another screen can reuse them without knowing how they are drawn.

#### How I accomplished the enhancements

| Enhancement | How it was done |
| --- | --- |
| 1. My name, asset and network images, with a fallback | `profileName` is `Joseph Lontoc`, and the AppBar shows it on the Profile tab. `UserAvatar` and `PostImage` pick `NetworkImage` when the path starts with `http` and `AssetImage` otherwise. An empty or failed avatar shows the initials, and an empty or failed photo shows a grey placeholder. `PostCard` treats `''` the same as `null`. The newsfeed and notification screens have examples of an asset, a network and an empty value. |
| 2. Followers and following | `profileFollowers` (`1.2K`) and `profileFollowing` (`248`) in `constants.dart`, shown in the profile header. |
| 3. Reuse the post card for wall posts | The Posts tab builds three `PostCard`s: one with a network photo and two text-only posts. |
| 4. About tab | Four `CustomInfo` rows about my studies and my interest in K-pop. `CustomInfo` got an optional `icon`, so a row can show an icon instead of a picture. |
| 5. Photos tab with `GridView` | `GridView.builder` with `SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2)`. The tiles are `PostImage`s that mix idol photos from `assets/images/` with network photos. |

#### Challenges and how I addressed them

| Challenge | Solution |
| --- | --- |
| Renaming the files and classes broke the imports in the screens. | Renamed the files with `git mv` (so the history follows them), renamed the classes and parameters, then ran `flutter analyze` until no errors were left. |
| The snippet's `PostCard` used a text date, but my card stores a `DateTime` so that "25 minutes ago" updates by itself. | Kept the `DateTime` and passed `DateTime.now().subtract(...)` from the profile screen. |
| The snippet's `CustomButton` had a comparison that did nothing (`buttonType == buttonType.toLowerCase();`) and swapped padding values in its filled style. | Compared the lower-case value inside the `if`, and used the same padding for both styles so Follow and Message have the same size as in the sample output. |
| `NotificationCard` printed `Post:` in front of every line, which does not fit the About tab. | Moved the prefix to the data (the notification screen passes `Post: Good morning!`), so `CustomInfo` prints exactly what it is given. |
| About rows needed an image, but a picture of a person does not fit "Works" or "Education". | Added an optional `icon` to `CustomInfo`. When it is set, an icon is shown instead of the avatar. |
| A `TabBarView` needs a bounded height, and the profile page already scrolls as a whole. | Put the `TabBarView` in a `SizedBox` with a fixed height (`_tabContentHeight`), as in the snippet. The trade-off is some blank space below a short tab. |
| A network image can be slow, missing or blocked, and a path can be empty. | `PostImage` shows a progress indicator while loading and a grey placeholder on an error or an empty path. `UserAvatar` falls back to the initials. Nothing crashes if the internet is off. |
| The cover and the photo tiles needed the same loading and error handling as a post image, but with square corners and a different height. | Added `height` and `borderRadius` options to `PostImage` instead of writing a second image widget. |
| The snippet used a link to a random image on Reddit for the avatar. | Used a DiceBear avatar instead. If the link ever fails, the initials of my name are shown. |

## Laboratory Activity 2A: List Widgets

### File structure

```text
lib/
├── screens/
│   ├── home_screen.dart
│   ├── newsfeed_screen.dart
│   ├── notification_screen.dart
│   ├── idols_screen.dart
│   └── profile_screen.dart
├── widgets/
│   ├── custom_text.dart
│   ├── newsfeed_card.dart
│   ├── notification.dart
│   ├── post_action_button.dart
│   ├── post_image.dart
│   └── user_avatar.dart
├── constants.dart
└── main.dart
```

### Screenshots

#### Before enhancement

| Newsfeed | Newsfeed, scrolled |
| --- | --- |
| <img src="screenshots/before/01_home.png" width="240" alt="Newsfeed before enhancement"> | <img src="screenshots/before/02_home_scrolled.png" width="240" alt="Scrolled newsfeed before enhancement"> |

#### After enhancement

| Photo post | Like count updated | Placeholder post | Text-only post |
| --- | --- | --- | --- |
| <img src="screenshots/01_home_photo_post.png" width="200" alt="Post with a photo"> | <img src="screenshots/02_like_count_updated.png" width="200" alt="Like count after tapping Like"> | <img src="screenshots/03_placeholder_post.png" width="200" alt="Post with a placeholder"> | <img src="screenshots/04_text_only_post.png" width="200" alt="Post without an image"> |

| Idols | Notifications | Profile |
| --- | --- | --- |
| <img src="screenshots/05_idols_tab.png" width="200" alt="Idols tab"> | <img src="screenshots/06_notifications_tab.png" width="200" alt="Notifications tab"> | <img src="screenshots/07_profile_tab.png" width="200" alt="Profile tab"> |

### Laboratory Discussion

**Question:** Discuss how you manage to do the posts and the notifications efficiently. Also, discuss how you accomplished the enhancements, state the challenges, and how you addressed them.

#### Managing the posts and notifications efficiently

1. **One reusable widget for each kind of item.** `NewsfeedCard` draws every post and `NotificationCard` draws every notification. A design change is made in one file and applies to all items. Smaller parts (`UserAvatar`, `PostImage`, `PostActionButton`, `CustomText`) are reused as well.
2. **Data is kept in lists.** Each screen holds a list of items, so adding a post or notification only needs one new entry. The post list is created once (`late final`), and the notification list is `static const`.
3. **`ListView.builder` builds items on demand.** Flutter builds the rows that are on or near the screen instead of laying out the whole list at once, so scrolling stays light as the list grows.

```dart
return ListView.builder(
  itemCount: _posts.length,
  itemBuilder: (context, index) => _posts[index],
);
```

4. **State is kept only where it is needed.** `AutomaticKeepAliveClientMixin` keeps the newsfeed's scroll position when switching tabs, and a post's like button is kept alive only while it is liked.

#### How I accomplished the enhancements

| Enhancement | How it was done |
| --- | --- |
| 1. Dynamic post | `NewsfeedCard` takes the like count, comment count and a `DateTime`. `formatDate` shows "25 minutes ago" for recent posts and a full date after a week. A post shows a photo (`imagePath`), a placeholder (`hasPlaceholder`) or no image. |
| 2. Dynamic AppBar title | `HomeScreen` keeps a list of titles in the same order as the pages and shows `_titles[_selectedIndex]`. |
| 3. More `BottomNavigationBarItem`s | Added Idols and Profile, for four items: Home, Idols, Notifications and Profile. |
| 4. App name | The app was renamed Kpopverse during development, then returned to Facebook. The final version keeps the name Facebook. |
| 5. Color palette | A violet palette was tried, then replaced with the Facebook scheme: blue, white and light grey, defined in `constants.dart`. |

#### Challenges and how I addressed them

| Challenge | Solution |
| --- | --- |
| A date stored as text could not change as the post got older. | Stored it as a `DateTime` and formatted it when the card is built. |
| Not every post has a photo. | Used a collection `if` / `else if` to choose between the photo, the placeholder and nothing. |
| A lazy list can discard a post's state when it scrolls out of view. | Used keep-alive mixins so likes are not reset. |
| With more than three items, `BottomNavigationBar` changes to its shifting style. | Set `type: BottomNavigationBarType.fixed`. |
| Flutter already has a class named `Notification`. | Named the widget class `NotificationCard` and kept the file name `notification.dart`. |
| Material 3 tinted the white AppBar. | Set `surfaceTintColor: Colors.transparent`. |
| Photos need permission to be reused. | Used Creative Commons photos from Wikimedia Commons and listed their credits. |
| Tall portrait photos could be cropped away from the face. | Aligned the crop of avatars and post images toward the top. |

## Laboratory Activity 1A: File Structuring | Design Pattern

### Laboratory Discussion

**Question:** Discuss how you integrate the image to the `newsfeed_card.dart` and make it dynamic whether it has an image or not.

#### 1. The image is an optional parameter

In `lib/widgets/newsfeed_card.dart`, the card takes the image as a nullable `String?`:

```dart
final String? imagePath;
final String? photoCredit;

const NewsfeedCard({
  ...
  this.imagePath,
  this.photoCredit,
});
```

Since `imagePath` is not `required`, a post can be created with or without a picture. A text-only post just leaves it out, and the default value is `null`.

#### 2. Collection `if` decides whether the image is shown

Inside the card's `Column`, the image is placed with Dart's collection `if`:

```dart
if (imagePath != null) PostImage(imagePath: imagePath!),
if (imagePath != null && photoCredit != null)
  Padding(
    ...
    child: CustomText(text: photoCredit!, ...),
  ),
```

- If `imagePath` is `null`, the `PostImage` widget is **not added to the widget tree at all**. No empty space or blank box is left, so the like/comment row moves up right under the post text.
- If `imagePath` is `null` but `hasPlaceholder` is `true`, a `PostPlaceholder` box is shown instead.
- If `imagePath` has a value, `PostImage` is added between the post content and the action buttons.
- The photo credit follows the same idea. It only appears when there is an image **and** a credit, so a credit can never show under a post with no picture.

#### 3. `PostImage` is a separate reusable widget

The image logic lives in `lib/widgets/post_image.dart` so that `NewsfeedCard` stays short and readable. `PostImage`:

- Accepts either a **network URL** (starts with `http`, uses `NetworkImage`) or a **local asset path** (uses `AssetImage`), so the same card works for both.
- Shows a `CircularProgressIndicator` while the image loads (`loadingBuilder`).
- Shows a grey broken-image placeholder if the image cannot be loaded (`errorBuilder`), so a bad path does not crash the screen.
- Uses `BoxFit.cover` with rounded corners (`ClipRRect`) and a responsive height from `flutter_screenutil`.

#### 4. The avatar also handles a missing image

`lib/widgets/user_avatar.dart` uses the same approach for the profile picture. `avatarPath` is nullable, and if it is `null` or fails to load, the avatar falls back to the user's initials (for example "K" for Karina) inside the `CircleAvatar`.

#### 5. Usage in `newsfeed_screen.dart`

```dart
// Post WITH an image
NewsfeedCard(
  userName: 'Winter',
  postContent: 'Winter is here ❄️ Thank you for always being with us!',
  date: DateTime(2026, 11, 15),
  avatarPath: 'assets/images/winter.jpg',
  imagePath: 'assets/images/winter_post.jpg',
  photoCredit: 'Photo: snow plumflower, CC BY-SA 2.0, via Wikimedia Commons',
),

// Post WITHOUT an image (just omit imagePath)
NewsfeedCard(
  userName: 'Karina',
  postContent: 'Ready for the stage tonight! 💙',
  date: DateTime(2026, 11, 27, 9),
),
```

#### 6. Asset setup

The local images are stored in `assets/images/` and registered in `pubspec.yaml`:

```yaml
flutter:
  assets:
    - assets/images/
```

After adding new asset files, the app has to be fully stopped and run again (`flutter run`). Hot reload and hot restart do not bundle new assets, so the images show the broken-image placeholder until the app is rebuilt.

#### Summary

| Case | `imagePath` | Result |
| --- | --- | --- |
| Text-only post | `null` | No image area is built, and the layout closes up. |
| Photo not available yet | `null`, `hasPlaceholder: true` | A placeholder box is shown. |
| Post with an image | a path or URL | `PostImage` is shown, with a loader while loading. |
| Image fails to load | invalid path or URL | A grey placeholder icon is shown instead of an error. |
| Image with a credit | path and `photoCredit` | The credit text is shown under the image. |

Making `imagePath` nullable and checking it with a collection `if` keeps one `NewsfeedCard` widget flexible for every kind of post, without duplicating the card for "with image" and "without image" versions.

## Photo credits

Photos from Wikimedia Commons, some resized and cropped in the app.

| File | Author | License | Link |
| --- | --- | --- | --- |
| `minji.jpg` | K-POPIT | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) | [Source](<https://commons.wikimedia.org/wiki/File:20230905_Minji_(NewJeans).jpg>) |
| `haerin.jpg` | K-POPIT | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) | [Source](<https://commons.wikimedia.org/wiki/File:20230905_Haerin_(NewJeans).jpg>) |
| `jihyo.jpg` | Pearly Gates Korea | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) | [Source](<https://commons.wikimedia.org/wiki/File:Park_Jihyo_for_Pearly_Gates_Korea_01.jpg>) |
| `sakura.jpg` | K-POPIT | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) | [Source](<https://commons.wikimedia.org/wiki/File:20230630_Sakura_(LE_SSERAFIM).jpg>) |
| `chaewon.jpg` | MUSHROOM COMPANY | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) | [Source](<https://commons.wikimedia.org/wiki/File:Kim_Chaewon_LE_SSERAFIM_220923.jpg>) |

Credits for the Karina and Winter photos appear under their posts. The Photos tab of Laboratory Activity 3A reuses the photos above. The other pictures in that activity are loaded from the internet (picsum.photos photos and DiceBear avatars).

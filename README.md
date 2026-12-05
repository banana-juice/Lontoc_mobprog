# Lontoc_mobprog

A Facebook-style app of K-pop idols, built with Flutter for Mobile Programming. The posts and notifications are made-up sample data for a class activity.

Repository: <https://github.com/banana-juice/Lontoc_mobprog>

- [Branches](#branches)
- [Laboratory Activity 4A: Detail Screen and Code Reusability](#laboratory-activity-4a-detail-screen-and-code-reusability)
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
| `lontoc_laboratory_4A` | Laboratory Activity 4A: Detail Screen and Code Reusability |

## Laboratory Activity 4A: Detail Screen and Code Reusability

Branch: `lontoc_laboratory_4A`

**Goal:** add a detail screen to the app, reuse existing code for it, and revise the code to fit.

Submission PDF: [`docs/LONTOC-Lab_Activity_4A__Detail_Screen.pdf`](docs/LONTOC-Lab_Activity_4A__Detail_Screen.pdf)

### Before and after

| | Before | After |
| --- | --- | --- |
| Tap a post card | Nothing happens | Opens the `DetailScreen` |
| Tap a notification | Nothing happens | Opens the `DetailScreen` |
| Notification picture | Initials if no image | Photo, or a person icon if no image |
| Likes on the detail screen | No detail screen | +1 when like is tapped |
| Author row | Written inside `PostCard` | Shared `PostHeader` widget |

### Screenshots

Taken from a web build in a 412 x 715 phone-sized window. The sandbox could not load the picsum.photos and DiceBear images, so those show their fallback.

**Before** (running the replicated code first)

| Newsfeed | Notifications |
| --- | --- |
| <img src="screenshots/lab4a/before/01_home.png" width="200" alt="Newsfeed before"> | <img src="screenshots/lab4a/before/02_notifications.png" width="200" alt="Notifications before"> |

**Enhancement 1: the `PostCard` is clickable.** Tap the card, the detail screen opens.

| Tap the post card | Detail screen |
| --- | --- |
| <img src="screenshots/lab4a/enhancements/1a_postcard_before_tap.png" width="200" alt="Post card outlined"> | <img src="screenshots/lab4a/enhancements/1b_postcard_opens_detail.png" width="200" alt="Detail screen opened"> |

**Enhancement 2: notification icon as image (person icon if no image).**

| Notifications |
| --- |
| <img src="screenshots/lab4a/enhancements/2_notification_images.png" width="200" alt="Notifications with photos and person icons"> |

**Enhancement 3: likes go up on the `DetailScreen`.**

| Before the click: 15200 | After the click: 15201 |
| --- | --- |
| <img src="screenshots/lab4a/enhancements/3a_likes_before_click.png" width="200" alt="15200 likes"> | <img src="screenshots/lab4a/enhancements/3b_likes_after_click.png" width="200" alt="15201 likes"> |

### What changed in the code

```text
lib/
├── screens/
│   └── detail_screen.dart        (new)
└── widgets/
    ├── custom_info.dart          (tap opens the detail screen)
    ├── post_action_button.dart   (new LikeModel, LikeButton uses it)
    ├── post_card.dart            (tap opens the detail screen)
    ├── post_header.dart          (new, shared author row)
    └── user_avatar.dart          (new fallbackIcon option)
```

`provider` was added to `pubspec.yaml`, as the activity requires.

### Discussion

#### How I did the enhancements

1. **Clickable `PostCard`:** the card is wrapped in an `InkWell` that opens the `DetailScreen` with `Navigator.push`. This is the same way a notification opens it.
2. **Notification image:** `CustomInfo` shows the idol's photo through `UserAvatar`. With no image, `UserAvatar(fallbackIcon: Icons.person)` shows a person icon.
3. **Likes:** a small `LikeModel` stores the number of likes. `LikeButton` reads it with `provider` and adds one when tapped (tap again to undo). A post card and its detail screen share one `LikeModel`, so the count is the same on both.

#### How the code is reused

- `PostHeader` (new) is the avatar, name and date row, used by both `PostCard` and `DetailScreen`.
- `PostImage`, `UserAvatar`, `LikeButton`, `CommentButton` and `CustomText` are reused as they are, not copied.
- `CustomInfo` is still used by the profile About tab. Those rows set `atProfiles: true`, so tapping them opens nothing.

#### Challenges

| Challenge | Solution |
| --- | --- |
| The snippet showed the text `'userName'` where the date should be. | Used the real date through `PostHeader`. |
| The snippet used `fbDarkPrimary`, which this project does not have. | Used the project colors in `constants.dart`. |
| The snippet only loaded network images, but this app also has asset photos. | Reused `PostImage` and `UserAvatar`, which handle both. |
| The snippet's like button did nothing. | Added `LikeModel` and `LikeButton`. |
| The card and detail screen could show different like counts. | They share one `LikeModel`. |
| The notification list was `const`, but dates need `DateTime.now()`. | Build the list in a method. |

#### Pictures

No new pictures were added. The detail screen reuses the idol photos in `assets/images/`, which are Creative Commons photos from Wikimedia Commons. Their credits are shown under each photo and listed in [Photo credits](#photo-credits).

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

#### How the widgets were integrated

The profile screen imports the existing widgets and passes data to them. Nothing was copied.

| Widget | Used on the profile screen for |
| --- | --- |
| `PostCard` (was `NewsfeedCard`) | The Posts tab |
| `CustomInfo` (was `NotificationCard`) | The About tab |
| `CustomButton` (new) | The Follow and Message buttons |
| `UserAvatar` | The profile picture |
| `PostImage` | The cover photo and the Photos grid |
| `CustomText` | All text |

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

The three tabs (`TabBar` and `TabBarView`) are methods that return a `Column` or `GridView` of these widgets. Shared data such as `profileName` lives in `constants.dart`, so changing it once changes it everywhere.

#### Enhancements

| Enhancement | How |
| --- | --- |
| 1. My name and images, with a fallback | `profileName`, asset and network images. Empty or failed images show initials or a grey box. |
| 2. Followers and following | `profileFollowers` and `profileFollowing` in `constants.dart`. |
| 3. Reuse the post card | The Posts tab has three `PostCard`s. |
| 4. About tab | Four `CustomInfo` rows. `CustomInfo` got an optional `icon`. |
| 5. Photos tab | `GridView.builder` with two columns of `PostImage`s. |

#### Challenges

| Challenge | Solution |
| --- | --- |
| Renaming files and classes broke the imports. | Renamed with `git mv`, fixed the imports, ran `flutter analyze`. |
| The snippet's date was text, but my card uses a `DateTime`. | Kept the `DateTime`. |
| The snippet's `CustomButton` had a comparison that did nothing. | Fixed the check and used the same padding for both styles. |
| `NotificationCard` printed `Post:` on every line, which does not suit the About tab. | Moved the prefix to the data. |
| About rows need an icon, not a picture. | Added the optional `icon` to `CustomInfo`. |
| A `TabBarView` needs a fixed height. | Put it in a `SizedBox`. |
| A network image can be slow, missing or blocked. | `PostImage` shows a loader, then a grey placeholder on error. |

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

#### Managing the posts and notifications

1. **One widget per item type.** `NewsfeedCard` draws every post and `NotificationCard` draws every notification, so a design change is made in one place.
2. **Data in lists.** Adding a post or notification is one new entry in a list.
3. **`ListView.builder`** builds only the rows on or near the screen, so long lists scroll smoothly.

```dart
return ListView.builder(
  itemCount: _posts.length,
  itemBuilder: (context, index) => _posts[index],
);
```

4. **Keep-alive** keeps the newsfeed scroll position when switching tabs, and keeps a post's like while it is liked.

#### Enhancements

| Enhancement | How |
| --- | --- |
| 1. Dynamic post | Like count, comment count and a `DateTime` ("25 minutes ago"). A post has a photo, a placeholder or no image. |
| 2. Dynamic AppBar title | A list of titles shown by `_selectedIndex`. |
| 3. More bottom bar items | Home, Idols, Notifications and Profile. |
| 4. App name | Kept as Facebook. |
| 5. Color palette | The Facebook colors in `constants.dart`. |

#### Challenges

| Challenge | Solution |
| --- | --- |
| A text date cannot change as a post gets older. | Store a `DateTime` and format it when building. |
| Not every post has a photo. | Collection `if` / `else if`. |
| A lazy list can reset a post's like when it scrolls away. | Keep-alive mixins. |
| More than three bottom items switch to the shifting style. | `type: BottomNavigationBarType.fixed`. |
| Flutter already has a `Notification` class. | Named the widget `NotificationCard`. |
| Material 3 tints the white AppBar. | `surfaceTintColor: Colors.transparent`. |

## Laboratory Activity 1A: File Structuring | Design Pattern

### Laboratory Discussion

**Question:** Discuss how you integrate the image to the `newsfeed_card.dart` and make it dynamic whether it has an image or not.

1. **The image is optional.** `imagePath` is a nullable `String?` and not `required`, so a post can be created with or without a picture.

```dart
final String? imagePath;

const NewsfeedCard({
  ...
  this.imagePath,
});
```

2. **A collection `if` decides if it is shown.** With no `imagePath`, `PostImage` is not added at all, so no blank space is left. The credit text only shows when there is an image and a credit.

```dart
if (imagePath != null) PostImage(imagePath: imagePath!),
```

3. **`PostImage` is its own widget** (`post_image.dart`). It loads a network URL or an asset path, shows a loader while loading, and shows a grey placeholder if the image fails.
4. **The avatar does the same.** `UserAvatar` shows the user's initials when there is no image.
5. **Assets** are listed in `pubspec.yaml` under `assets/images/`. After adding assets, stop and run the app again, because hot reload does not bundle new assets.

| `imagePath` | Result |
| --- | --- |
| `null` | No image, the layout closes up |
| `null` and `hasPlaceholder: true` | A placeholder box |
| A path or URL | `PostImage` with a loader |
| A bad path or URL | A grey placeholder icon |

## Photo credits

Photos from Wikimedia Commons, some resized and cropped in the app.

| File | Author | License | Link |
| --- | --- | --- | --- |
| `minji.jpg` | K-POPIT | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) | [Source](<https://commons.wikimedia.org/wiki/File:20230905_Minji_(NewJeans).jpg>) |
| `haerin.jpg` | K-POPIT | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) | [Source](<https://commons.wikimedia.org/wiki/File:20230905_Haerin_(NewJeans).jpg>) |
| `jihyo.jpg` | Pearly Gates Korea | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) | [Source](<https://commons.wikimedia.org/wiki/File:Park_Jihyo_for_Pearly_Gates_Korea_01.jpg>) |
| `sakura.jpg` | K-POPIT | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) | [Source](<https://commons.wikimedia.org/wiki/File:20230630_Sakura_(LE_SSERAFIM).jpg>) |
| `chaewon.jpg` | MUSHROOM COMPANY | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) | [Source](<https://commons.wikimedia.org/wiki/File:Kim_Chaewon_LE_SSERAFIM_220923.jpg>) |

Credits for the Karina and Winter photos appear under their posts. The Photos tab of Laboratory Activity 3A and the detail screen of Laboratory Activity 4A reuse the photos above. The other pictures in that activity are loaded from the internet (picsum.photos photos and DiceBear avatars).

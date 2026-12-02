# jamandre_mobprog

A new Flutter project.

Commit 1 - 3:39 PM - Dec 1, 2026 
* No enhancements

Commit 2 - 4:31 PM - Dec 1, 2026 
* With Enhancements

## Lab Activity 1A Discussion:

Laboratory Discussion: Discuss how you integrate the Image to the newsfeed_card.dart and make it dynamic
whether it has image or not. (Write your answer in a README.md file. Include the README.md file in your GitHub project repository)

For the newsfeed, I implemented using constructor this.hasImage then added assets. 
PostImage was used to adjust the proportions needed.

newsfeed_card.dart line 95

            SizedBox(height: ScreenUtil().setHeight(5)),
            if (hasImage == true)
              const PostImage(path: 'assets/images/iron man bombing.jpg')

newsfeed_screen.dart avatarPath: was used for adding profile avatars on topleft

```dart 
@override
Widget build(BuildContext context) {
return ListView(
children: const [
NewsfeedCard(
userName: 'Steve Rogers',
postContent: 'I can do this all day! #AvengersAssemble',
date: '2 hours ago',
numOfLikes: 10,
avatarPath: 'assets/images/steve rogers avatar.jpg',
),
NewsfeedCard(
userName: 'Tony Stark',
postContent: 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
date: 'December 1, 2023',
numOfLikes: 3000,
hasImage: true,
avatarPath: 'assets/images/iron man avatar.jpg',
),
],
);
}
```

## Lab Activity 1B: discussion

I used one reusable widget for posts (`NewsfeedCard`) and one for notifications (`NotificationWidget`), so the screens only pass in data. The 10 posts are shown with `ListView.builder`, which only builds the cards on screen, and the 20 notifications use `ListView.separated` to build each item and its divider from an index.

Each post has its own likes and date. A post can show a photo, a `Placeholder`, or nothing if `hasImage` is false. The AppBar title changes with the selected tab, I added a Profile tab, and the app name and new colors are in `constants.dart`.

One challenge was that the Notifications tab opened a page that didn't exist, because the `PageView` only had the newsfeed. I fixed it by adding a page for each tab in the same order as the navigation items.

## Lab Activity 3: discussion

Branch: `jamandre_laboratory_3A`

I renamed `newsfeed_card.dart` to `post_card.dart` (`PostCard`) and `notification_widget.dart` to `custom_info.dart` (`CustomInfo`), then added `profile_screen.dart` and `custom_button.dart`. Since the widgets only take data through their constructors, I could reuse them on another screen without copying code. The newsfeed and the Posts tab of the profile both use `PostCard`. The notifications list and the About tab both use `CustomInfo`. The Follow and Message buttons use `CustomButton` with a different `buttonType`. The Photos tab uses `GridView.builder`. The profile name and the follower and following counts are in `constants.dart`, so the AppBar title and the profile header read the same values.

The first challenge was images. The old card only used `Image.asset`, so a URL or an empty string would crash or leave a blank space. I added an `imageFrom()` helper in `constants.dart`. It returns an `AssetImage` for a local path, a `NetworkImage` for an `http` URL, and `null` when the value is empty. Every widget then shows its own fallback: the first letter of the name, a person or other icon, or a `Placeholder`. `errorBuilder` covers network images that fail to load.

The second challenge was renaming the files. Every import and class name that used the old files had to change, or the app wouldn't build. I updated the imports in each screen and ran `flutter analyze` until it found no issues.

The third challenge was putting a `TabBarView` inside a scrolling profile page. It needs a fixed height there, so I wrapped it in a `SizedBox`. I also set `primary: false` on the photo grid so it doesn't fight the outer scroll view.

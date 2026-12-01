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
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jamandre_mobprog/constants.dart';
import 'package:jamandre_mobprog/widgets/custom_text.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final bool? hasImage;
  final String? avatarPath;
  final String? imagePath;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.hasImage,
    this.avatarPath,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    return Card(
      margin: EdgeInsets.all(screenUtilSp),
      child: Padding(
        padding: EdgeInsets.all(screenUtilSp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // asset or network photo, first-letter fallback when empty
                CircleAvatar(
                  backgroundColor: fbPrimary,
                  backgroundImage: imageFrom(avatarPath),
                  onBackgroundImageError: imageFrom(avatarPath) == null
                      ? null
                      : (_, _) {},
                  child: imageFrom(avatarPath) == null
                      ? CustomText(
                          text: userName.isEmpty ? '?' : userName[0],
                          fontSize: screenUtilFontUserNameSize,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        )
                      : null,
                ),
                SizedBox(width: screenUtilWidth),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: screenUtilFontUserNameSize,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(3)),
                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: screenUtilIconSize,
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            // post Content
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            if (hasImage == true) PostImage(path: imagePath),

            // like count (reactions disregarded per instructions)
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: ScreenUtil().setHeight(6),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 9,
                    backgroundColor: fbPrimary,
                    child: Icon(Icons.thumb_up, size: 11, color: Colors.white),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(5)),
                  CustomText(
                    text: '${numOfLikes ?? 0}',
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey,
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                PostAction(icon: Icons.thumb_up_outlined, label: 'Like'),
                PostAction(icon: Icons.chat_bubble_outline, label: 'Comment'),
                PostAction(icon: Icons.share_outlined, label: 'Share'),
              ],
            ),
            const Divider(height: 1),
            Align(
              alignment: Alignment.centerRight,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomText(
                    text: 'Most relevant',
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey,
                  ),
                  const Icon(Icons.arrow_drop_down, color: Colors.grey),
                ],
              ),
            ),
            Row(
              children: [
                const CircleAvatar(
                  radius: 14,
                  child: Icon(Icons.person, size: 18),
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setWidth(10),
                    ),
                    height: ScreenUtil().setHeight(28),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(14)),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomText(
                            text: 'Write a comment...',
                            fontSize: ScreenUtil().setSp(11),
                            color: Colors.grey,
                          ),
                        ),
                        for (final icon in const [
                          Icons.sticky_note_2_outlined,
                          Icons.emoji_emotions_outlined,
                          Icons.camera_alt_outlined,
                          Icons.gif_box_outlined,
                        ])
                          Padding(
                            padding: const EdgeInsets.only(left: 6),
                            child: Icon(icon, size: 16, color: Colors.grey),
                          ),
                      ],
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
    );
  }
}

/// Post photo area: asset or network image, Placeholder when the path is
/// empty or the image fails to load.
class PostImage extends StatelessWidget {
  final String? path;

  const PostImage({super.key, this.path});

  @override
  Widget build(BuildContext context) {
    final height = ScreenUtil().setHeight(200);
    final image = imageFrom(path);
    final fallback = Placeholder(fallbackHeight: height, color: fbLightPrimary);
    return ClipRRect(
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
      child: image == null
          ? fallback
          : Image(
              image: image,
              width: double.infinity,
              height: height,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => fallback,
            ),
    );
  }
}

/// Icon + label button used for Like / Comment / Share.
class PostAction extends StatelessWidget {
  final IconData icon;
  final String label;

  const PostAction({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: fbDarkPrimary),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: fbDarkPrimary,
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jamandre_mobprog/constants.dart';
import 'package:jamandre_mobprog/widgets/custom_text.dart';

/// Avatar + name, post line and description. Used by the notification list
/// and the profile About tab.
class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.fallbackIcon = Icons.person,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarImage;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) {
    final image = imageFrom(avatarImage);
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: fbLightPrimary,
            backgroundImage: image,
            onBackgroundImageError: image == null ? null : (_, _) {},
            child: image == null
                ? Icon(fallbackIcon, color: Colors.white)
                : null,
          ),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(15),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

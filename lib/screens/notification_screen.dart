import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jamandre_mobprog/widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

// name + avatar: asset path, network URL, or empty (falls back to an icon)
const _people = [
  ('Steve Rogers', 'assets/images/steve rogers avatar.jpg'),
  ('Tony Stark', 'assets/images/iron man avatar.jpg'),
  ('Thor Odinson', 'assets/images/thor user avatar.jpg'),
  (
    'Natasha Romanoff',
    'https://api.dicebear.com/9.x/avataaars/png?seed=Natasha',
  ),
  ('Bruce Banner', ''),
];
const _actions = [
  'liked your post',
  'commented on your post',
  'shared your post',
  'reacted to your photo',
];

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: 20,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final (name, avatar) = _people[index % _people.length];
          return CustomInfo(
            name: name,
            post: 'Post #${index + 1}',
            description: _actions[index % _actions.length],
            avatarImage: avatar,
          );
        },
      ),
    );
  }
}

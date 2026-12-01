import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jamandre_mobprog/widgets/notification_widget.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

const _names = [
  'Steve Rogers',
  'Tony Stark',
  'Thor Odinson',
  'Natasha Romanoff',
  'Bruce Banner',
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
        itemBuilder: (context, index) => NotificationWidget(
          name: _names[index % _names.length],
          post: 'Post #${index + 1}',
          description: _actions[index % _actions.length],
        ),
      ),
    );
  }
}

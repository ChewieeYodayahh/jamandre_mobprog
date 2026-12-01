import 'package:material_ui/material_ui.dart';
import 'package:jamandre_mobprog/widgets/newsfeed_card.dart';

const _posts = [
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
    imagePath: 'assets/images/iron man bombing.jpg',
    avatarPath: 'assets/images/iron man avatar.jpg',
  ),
  NewsfeedCard(
    userName: 'Thor Odinson',
    postContent: 'Another! *smashes mug*',
    date: 'November 30',
    numOfLikes: 845,
    hasImage: true,
    avatarPath: 'assets/images/thor user avatar.jpg',
  ),
  NewsfeedCard(
    userName: 'Natasha Romanoff',
    postContent: 'I have red in my ledger. Working on it.',
    date: 'November 28',
    numOfLikes: 512,
  ),
  NewsfeedCard(
    userName: 'Bruce Banner',
    postContent: "That's my secret. I'm always angry.",
    date: 'November 25',
    numOfLikes: 1290,
    hasImage: true,
  ),
  NewsfeedCard(
    userName: 'Peter Parker',
    postContent: 'Just finished my homework, now off to save the city!',
    date: 'November 22',
    numOfLikes: 2033,
  ),
  NewsfeedCard(
    userName: 'Wanda Maximoff',
    postContent: 'Sitcom marathon this weekend. Recommendations?',
    date: 'November 18',
    numOfLikes: 377,
    hasImage: true,
  ),
  NewsfeedCard(
    userName: 'Clint Barton',
    postContent: 'Never miss. Well, almost never.',
    date: 'November 15',
    numOfLikes: 98,
  ),
  NewsfeedCard(
    userName: 'Sam Wilson',
    postContent: 'On your left.',
    date: 'November 10',
    numOfLikes: 640,
  ),
  NewsfeedCard(
    userName: 'Carol Danvers',
    postContent: 'Higher, further, faster. Back from space!',
    date: 'November 3',
    numOfLikes: 1501,
    hasImage: true,
  ),
];

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) => _posts[index],
    );
  }
}

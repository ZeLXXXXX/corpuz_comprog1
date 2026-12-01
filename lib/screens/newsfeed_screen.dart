import 'package:flutter/material.dart';
import 'package:corpuz_comprog1/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Steve Rogers',
          postContent:
              'Keep watch in the night sky—every detail matters. #AvengersAssemble',
          date: '2 hours ago',
          numOfLikes: 10,
          avatarUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
          postImageUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
        ),
        NewsfeedCard(
          userName: 'Tony Stark',
          postContent:
              'Upgraded night-vision optics online. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          avatarUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
          postImageUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
        ),
      ],
    );
  }
}
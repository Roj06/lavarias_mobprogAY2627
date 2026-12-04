import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class _Post {
  const _Post({
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.numOfComments,
    required this.numOfShares,
    this.imagePath,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final int numOfComments;
  final int numOfShares;
  final String? imagePath;
}

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<_Post> _posts = [
    _Post(
      userName: 'Cyrus Robles',
      postContent: 'Kamusta! Hope everyone is having a great day.',
      date: 'October 11',
      numOfLikes: 100,
      numOfComments: 18,
      numOfShares: 4,
      imagePath: 'lib/widgets/1.jpg',
    ),
    _Post(
      userName: 'Roben Juanatas',
      postContent: 'Anong nangyare!',
      date: 'December 2',
      numOfLikes: 200,
      numOfComments: 42,
      numOfShares: 5,
      imagePath: 'lib/widgets/2.jpg',
    ),
    _Post(
      userName: 'Mika Santos',
      postContent: 'Tulog na ako! Goodnight everyone! ',
      date: 'November 28',
      numOfLikes: 84,
      numOfComments: 12,
      numOfShares: 3,
      imagePath: 'lib/widgets/3.jpg',
    ),
    _Post(
      userName: 'Andre Cruz',
      postContent: 'Yare di pa ako tapos sa project ko!',
      date: 'November 26',
      numOfLikes: 56,
      numOfComments: 9,
      numOfShares: 1,
      imagePath: 'lib/widgets/4.jpg',
    ),
    _Post(
      userName: 'Leah Garcia',
      postContent: 'what the heck is happening in this world!',
      date: 'November 24',
      numOfLikes: 143,
      numOfComments: 27,
      numOfShares: 8,
      imagePath: 'lib/widgets/5.jpg',
    ),
    _Post(
      userName: 'Paolo Reyes',
      postContent: 'Finally finished my latest project. Time to celebrate!',
      date: 'November 21',
      numOfLikes: 91,
      numOfComments: 16,
      numOfShares: 2,
      imagePath: 'lib/widgets/6.jpg',
    ),
    _Post(
      userName: 'Nina Flores',
      postContent: 'Why is everyone so angry these days?',
      date: 'November 19',
      numOfLikes: 37,
      numOfComments: 31,
      numOfShares: 0,
      imagePath: 'lib/widgets/7.jpg',
    ),
    _Post(
      userName: 'Jules Mendoza',
      postContent: 'Made it through a busy week. Proud of us!',
      date: 'November 17',
      numOfLikes: 176,
      numOfComments: 22,
      numOfShares: 6,
    ),
    _Post(
      userName: 'Sam Dela Cruz',
      postContent: 'Sharing a few snapshots from today.',
      date: 'November 15',
      numOfLikes: 68,
      numOfComments: 11,
      numOfShares: 2,
    ),
    _Post(
      userName: 'Toni Villanueva',
      postContent: 'Keep showing up for the things that matter to you.',
      date: 'November 12',
      numOfLikes: 122,
      numOfComments: 19,
      numOfShares: 7,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          userName: post.userName,
          postContent: post.postContent,
          numOfLikes: post.numOfLikes,
          numOfComments: post.numOfComments,
          numOfShares: post.numOfShares,
          imagePath: post.imagePath,
          date: post.date,
        );
      },
    );
  }
}

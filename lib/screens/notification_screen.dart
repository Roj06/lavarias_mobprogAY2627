import '../widgets/notification.dart' as notif;
import 'package:flutter/material.dart';

class _NotificationItem {
  const _NotificationItem(this.name, this.post, this.description);

  final String name;
  final String post;
  final String description;
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<_NotificationItem> _notifications = [
    _NotificationItem('Ava Martin', 'your photo', 'Loved your latest update.'),
    _NotificationItem('Noah Lee', 'your post', 'Added a thoughtful comment.'),
    _NotificationItem('Mia Chen', 'your story', 'Replied: Looking great!'),
    _NotificationItem('Ethan Cruz', 'your photo', 'Reacted to your post.'),
    _NotificationItem(
      'Sofia Reyes',
      'your post',
      'Mentioned you in a comment.',
    ),
    _NotificationItem('Liam Patel', 'your story', 'Sent you a reaction.'),
    _NotificationItem('Isla Garcia', 'your photo', 'Shared a memory with you.'),
    _NotificationItem('Mateo Kim', 'your post', 'Liked your update.'),
    _NotificationItem('Amara Davis', 'your story', 'Replied: Kamusta!'),
    _NotificationItem('Leo Santos', 'your photo', 'Tagged you in a post.'),
    _NotificationItem('Zoe Rivera', 'your post', 'Added a comment.'),
    _NotificationItem('Kai Thompson', 'your story', 'Reacted to your story.'),
    _NotificationItem('Ella Flores', 'your photo', 'Loved this moment.'),
    _NotificationItem('Lucas Wong', 'your post', 'Shared your update.'),
    _NotificationItem('Aria Mendoza', 'your story', 'Sent you a message.'),
    _NotificationItem('Gabriel Young', 'your photo', 'Liked your picture.'),
    _NotificationItem('Luna Torres', 'your post', 'Mentioned you in a post.'),
    _NotificationItem('Daniel Brooks', 'your story', 'Replied: See you soon!'),
    _NotificationItem(
      'Nora Villanueva',
      'your photo',
      'Commented on your post.',
    ),
    _NotificationItem('Rafael Moore', 'your post', 'Reacted to your update.'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: _notifications.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final notification = _notifications[index];
        return notif.Notification(
          name: notification.name,
          post: notification.post,
          description: notification.description,
        );
      },
    );
  }
}

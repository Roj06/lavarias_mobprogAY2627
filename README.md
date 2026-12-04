## Lab Activity 2: Discussion

 I managed the posts and notifications by organizing them into reusable Flutter widgets and separate screen classes. In newsfeed_screen.dart, post data such as the author, content, date, reactions, comments, shares, and image are stored in a static list. ListView.builder efficiently displays only the needed cards. The newsfeed_card.dart widget receives this data and presents it consistently using responsive sizing from flutter_screenutil.

For notifications, notification_screen.dart stores each item with its sender’s name and activity. ListView.separated efficiently builds the list and automatically adds dividers. This separation of data and presentation makes the application easier to maintain and expand.

I accomplished the enhancement by adding local image assets to the first seven posts. Each post card uses Image.asset to display its image, while errorBuilder shows a placeholder if an image fails to load. This ensures that an unavailable image does not break the interface.
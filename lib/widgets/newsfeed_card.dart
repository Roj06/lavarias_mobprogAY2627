import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final int numOfComments;
  final int numOfShares;
  final bool hasImage;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.numOfShares = 0,
    this.hasImage = false,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: ScreenUtil().setSp(18),
                  backgroundColor: fbLightPrimary,
                  child: Icon(
                    Icons.person,
                    color: fbDarkPrimary,
                    size: ScreenUtil().setSp(22),
                  ),
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: ScreenUtil().setSp(15),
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
                          size: ScreenUtil().setSp(15),
                        ),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            // Post Content
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            hasImage == true
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(ScreenUtil().setSp(4)),
                    child: SizedBox(
                      height: ScreenUtil().setHeight(220),
                      width: double.infinity,
                      child: Image.asset(
                        'lib/widgets/Pinterest.jpg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Placeholder(
                              color: Colors.grey,
                              strokeWidth: 2,
                            ),
                      ),
                    ),
                  )
                : SizedBox(height: ScreenUtil().setHeight(1)),
            SizedBox(height: ScreenUtil().setHeight(8)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(4),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.thumb_up,
                        size: ScreenUtil().setSp(14),
                        color: fbPrimary,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(4)),
                      CustomText(
                        text: numOfLikes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomText(
                        text: '$numOfComments Comments',
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(8)),
                      CustomText(
                        text: '$numOfShares Shares',
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    debugPrint('Liked');
                  },
                  borderRadius: BorderRadius.circular(ScreenUtil().setSp(20)),
                  child: Padding(
                    padding: EdgeInsets.all(ScreenUtil().setSp(8)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.thumb_up, color: fbDarkPrimary),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: numOfLikes.toString(),
                          fontSize: ScreenUtil().setSp(12),
                          color: fbDarkPrimary,
                        ),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(ScreenUtil().setSp(20)),
                  child: Padding(
                    padding: EdgeInsets.all(ScreenUtil().setSp(8)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.comment, color: fbDarkPrimary),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: 'Comment',
                          fontSize: ScreenUtil().setSp(12),
                          color: fbDarkPrimary,
                        ),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(ScreenUtil().setSp(20)),
                  child: Padding(
                    padding: EdgeInsets.all(ScreenUtil().setSp(8)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.redo, color: fbDarkPrimary),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: 'Share',
                          fontSize: ScreenUtil().setSp(12),
                          color: fbDarkPrimary,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                CircleAvatar(
                  radius: ScreenUtil().setSp(12),
                  backgroundColor: fbLightPrimary,
                  child: Icon(
                    Icons.person,
                    color: fbDarkPrimary,
                    size: ScreenUtil().setSp(14),
                  ),
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setSp(10),
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomText(
              text: 'View comments',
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

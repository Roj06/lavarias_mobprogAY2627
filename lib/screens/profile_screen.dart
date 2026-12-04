import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: ScreenUtil().setSp(48),
            backgroundColor: brandLight,
            child: Icon(
              Icons.person,
              color: brandDark,
              size: ScreenUtil().setSp(56),
            ),
          ),
          SizedBox(height: ScreenUtil().setHeight(16)),
          CustomText(
            text: 'Cyrus Robles',
            fontSize: ScreenUtil().setSp(22),
            color: brandDark,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(height: ScreenUtil().setHeight(6)),
          CustomText(
            text: 'Welcome to my social profile!',
            fontSize: ScreenUtil().setSp(14),
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}

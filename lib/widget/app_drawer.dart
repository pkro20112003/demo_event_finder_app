import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test/screen/my_profile_screen.dart';
import 'package:test/utils/app_colors.dart';
import 'package:test/utils/utils.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: AppColors.purple),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.asset(AppImages.profile, fit: BoxFit.fill),
                ),
                gapH20,
                Text(
                  "Pratik Rao",
                  style: FontStyles.h3(color: AppColors.white),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home', style: FontStyles.h4()),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('My profile', style: FontStyles.h4()),
            onTap: () {
              Navigator.pop(context);
              Get.to(MyProfileScreen());
            },
          ),
        ],
      ),
    );
  }
}

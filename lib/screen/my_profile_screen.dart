import 'package:flutter/material.dart';
import 'package:test/utils/app_colors.dart';
import 'package:test/utils/utils.dart';
import 'package:test/widget/background_screen.dart';
import 'package:test/widget/snackbars.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        centerTitle: true,
        title: Text("My Profile", style: FontStyles.h5()),
      ),
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: ExactSplashBackgroundPainter()),
          ),
          Column(
            children: [
              gapH12,
              Hero(
                tag: "my pic",
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.asset(AppImages.profile, fit: BoxFit.fill),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Pratik Rao",
                      style: FontStyles.h3(color: AppColors.black),
                    ),
                    Text("pkro2003@gmail.com", style: FontStyles.h5()),

                    Text("User id: CB8167", style: FontStyles.bodyLarge()),
                    gapH20,
                    Divider(color: AppColors.black),

                    ListTile(
                      leading: Icon(Icons.star),
                      title: Text('Saved Events', style: FontStyles.h4()),
                      trailing: Icon(Icons.arrow_forward),
                      onTap: () {
                        showSingleSnackbar(
                          title: "Wait !",
                          message: "Work on Progress",
                          success: true,
                        );
                      },
                    ),
                    gapH8,
                    ListTile(
                      leading: Icon(Icons.settings),
                      title: Text('Settings', style: FontStyles.h4()),
                      trailing: Icon(Icons.arrow_forward),
                      onTap: () {
                        showSingleSnackbar(
                          title: "Wait !",
                          message: "Work on Progress",
                          success: true,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test/controller/controller.dart';
import 'package:test/utils/app_colors.dart';
import 'package:test/utils/utils.dart';
import 'package:test/widget/app_drawer.dart';
import 'package:test/widget/background_screen.dart';
import 'package:test/widget/event_card.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final EventController controller = Get.put(EventController());
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: AppDrawer(),
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: ExactSplashBackgroundPainter()),
          ),
          GetBuilder<EventController>(
            builder: (controller) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  gapH50,
                  _header(_scaffoldKey),
                  gapH16,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Welcome 👋",
                          style: FontStyles.bodyMedium(color: AppColors.black1),
                        ),
                        Text(
                          controller.name,
                          style: FontStyles.h2(color: AppColors.black1),
                        ),
                        Text(
                          controller.id,
                          style: FontStyles.bodyMedium(
                            color: AppColors.themeGrey,
                          ),
                        ),
                        gapH20,
                        Text(
                          "Upcoming Events",
                          style: FontStyles.h3(color: AppColors.black1),
                        ),

                        gapH20,
                      ],
                    ),
                  ),
                  // 🔥 EVENT LIST
                  Expanded(
                    child: controller.isLoading
                        ? Center(child: CircularProgressIndicator())
                        : controller.events.isEmpty
                        ? Center(
                            child: Text(
                              "No Events Found",
                              style: FontStyles.h5(),
                            ),
                          )
                        : ListView.builder(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            itemCount: controller.events.length,
                            itemBuilder: (context, index) {
                              final event = controller.events[index];
                              return EventCard(event: event);
                            },
                          ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

// 🔹 Header
Widget _header(GlobalKey<ScaffoldState> scaffoldKey) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: Image.asset(AppImages.profile, fit: BoxFit.fill),
        ),

        const Spacer(),
        IconButton(
          icon: const Icon(Icons.menu, size: 26),
          onPressed: () {
            scaffoldKey.currentState?.openEndDrawer();
          },
        ),
      ],
    ),
  );
}

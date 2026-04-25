import 'package:flutter/material.dart';
import 'package:test/model/event.dart';
import 'package:test/utils/app_colors.dart';
import 'package:test/utils/utils.dart';
import 'package:test/widget/background_screen.dart';
import 'package:test/widget/button_widget.dart';
import 'package:test/widget/snackbars.dart';

// ignore: must_be_immutable
class EventScreen extends StatelessWidget {
  Event event;
  EventScreen({required this.event, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        centerTitle: true,
        title: Text(event.category, style: FontStyles.h5()),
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
                tag: event.id,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(event.image),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: FontStyles.h3(color: AppColors.black),
                    ),
                    Text(event.category, style: FontStyles.h5()),
                    Text(
                      "${event.date} at ${event.time}",
                      style: FontStyles.bodyLarge(),
                    ),
                    Text(
                      "Location: ${event.location}",
                      style: FontStyles.bodyLarge(),
                    ),
                    gapH12,
                    Text(event.description, style: FontStyles.bodyLarge()),
                    gapH20,
                    ButtonWidget(
                      isColor: true,
                      title: "Get Tickets",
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

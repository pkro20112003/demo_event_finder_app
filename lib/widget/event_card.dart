import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test/model/event.dart';
import 'package:test/screen/event_screen.dart';
import 'package:test/utils/app_colors.dart';
import 'package:test/utils/utils.dart';

class EventCard extends StatelessWidget {
  final Event event;

  const EventCard({required this.event});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Get.to(() => EventScreen(event: event));
        },
        child: Row(
          children: [
            // 📸 Image
            Hero(
              tag: event.id,
              child: Padding(
                padding: const EdgeInsets.only(top: 8, left: 8, bottom: 8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    event.image,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            SizedBox(width: 12),

            // 📄 Info
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: FontStyles.bodyLarge(color: AppColors.black1),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "${event.date} • ${event.time}",
                      style: FontStyles.bodySmall(color: AppColors.themeGrey),
                    ),
                    Text(
                      event.location,
                      style: FontStyles.bodySmall(color: AppColors.themeGrey),
                    ),
                    Text(
                      event.distance,
                      style: FontStyles.bodySmall(color: AppColors.themeGrey),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

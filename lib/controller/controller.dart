import 'package:get/get.dart';
import 'package:test/model/event.dart';
import 'package:test/service/api_services.dart';

class EventController extends GetxController {
  bool isLoading = true;
  List<Event> events = [];
  String name = "Pratik Rao";
  String id = "CB8167";

  @override
  void onInit() {
    fetchEvents();
    super.onInit();
  }

  void fetchEvents() async {
    try {
      isLoading = true;
      update();
      final data = await ApiService.fetchEvents();
      events = data;
    } catch (e) {
      Get.snackbar("Error", "Failed to load events");
    } finally {
      isLoading = false;
      update();
    }
  }
}

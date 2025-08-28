import 'package:get/get.dart';
import '../data/mock_announcements.dart';
import '../data/models/announcement.dart';

class AnnouncementController extends GetxController {
  final announcements = <Announcement>[].obs;

  @override
  void onInit() {
    announcements.assignAll(mockAnnouncements);
    super.onInit();
  }
}

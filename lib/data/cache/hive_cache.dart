import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';

class HiveCache {
  static const feedBox = 'feed_box_v1';

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox<String>(feedBox);
  }

  Future<void> putFeedPage(int page, List<Map<String, dynamic>> items) async {
    final box = Hive.box<String>(feedBox);
    await box.put('page_$page', jsonEncode(items));
  }

  List<Map<String, dynamic>> getFeedPage(int page) {
    final box = Hive.box<String>(feedBox);
    final s = box.get('page_$page');
    if (s == null) return [];
    final list = jsonDecode(s) as List<dynamic>;
    return list.cast<Map<String, dynamic>>();
  }
}

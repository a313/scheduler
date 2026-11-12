import 'dart:developer';

import 'package:aio/domain/repo_abs/notification_repo_abs.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart';

class NotificationRepoImpl extends NotificationRepo {
  late FlutterLocalNotificationsPlugin _;

  NotificationRepoImpl() {
    _ = FlutterLocalNotificationsPlugin();
    init();
  }
  void init() {
    _.initialize(
      settings:
          const InitializationSettings(iOS: DarwinInitializationSettings()),
    );
  }

  @override
  void cancelAll() {
    _.cancelAll();
  }

  @override
  void show(String title, String desc) {
    _.show(
      id: 0,
      title: title,
      body: desc,
      notificationDetails: const NotificationDetails(),
    );
  }

  @override
  void createNoti(int id, String title, String desc, DateTime time) {
    log('CreateNoti $title - $desc At:${time.toIso8601String()}');
    const detail = NotificationDetails(
      iOS: DarwinNotificationDetails(sound: 'sound/meoi.caf'),
      android: AndroidNotificationDetails(
        'android_id',
        'android_name',
        sound: RawResourceAndroidNotificationSound('assets/sound/meoi.mp4'),
      ),
    );
    _.zonedSchedule(
      id: id,
      title: title,
      body: desc,
      scheduledDate: TZDateTime.from(time.toUtc(), UTC),
      notificationDetails: detail,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }
}

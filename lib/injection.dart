import 'package:aio/core/utils/util.dart';
import 'package:aio/data/drift_db/database.dart';
import 'package:aio/data/repo_impl/class_room_repo_impl.dart';
import 'package:aio/data/repo_impl/event_repo_impl.dart';
import 'package:aio/data/repo_impl/flashcard_repo_impl.dart';
import 'package:aio/data/repo_impl/local_data_repo_impl.dart';
import 'package:aio/data/repo_impl/notification_repo_impl.dart';
import 'package:aio/data/repo_impl/reminder_repo_impl.dart';
import 'package:aio/data/repo_impl/schedule_repo_impl.dart';
import 'package:aio/data/repo_impl/student_repo_impl.dart';
import 'package:aio/data/repo_impl/transcript_repo_impl.dart';
import 'package:aio/data/sqlite_db/class_room_db.dart';
import 'package:aio/data/sqlite_db/db_helper.dart';
import 'package:aio/data/sqlite_db/event_db.dart';
import 'package:aio/data/sqlite_db/reminder_db.dart';
import 'package:aio/data/sqlite_db/schedule_db.dart';
import 'package:aio/data/sqlite_db/student_db.dart';
import 'package:aio/domain/repo_abs/flashcard_repo_abs.dart';
import 'package:aio/domain/repo_abs/transcript_repo_abs.dart';
import 'package:aio/domain/usecases/class_room_usecases.dart';
import 'package:aio/domain/usecases/event_usecases.dart';
import 'package:aio/domain/usecases/flashcard_docs_sync.dart';
import 'package:aio/domain/usecases/local_usecase.dart';
import 'package:aio/domain/usecases/notification_usecases.dart';
import 'package:aio/domain/usecases/reminder_usecases.dart';
import 'package:aio/domain/usecases/schedule_usecases.dart';
import 'package:aio/domain/usecases/student_usecases.dart';
import 'package:aio/global.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class DependencyInjection {
  static Future<void> injection() async {
    Get.put(Global());
    final local = Get.put(LocalUseCases(LocalDataImpl(GetStorage())));
    final driftDb = Get.put(AppDatabase(), permanent: true);
    Get.put<TranscriptRepo>(TranscriptRepoImpl(driftDb), permanent: true);
    final flashcards = Get.put<FlashcardRepo>(
      FlashcardRepoImpl(driftDb),
      permanent: true,
    );
    try {
      await FlashcardDocsSync(flashcards, local).sync(driftDb.schemaVersion);
    } catch (error, stackTrace) {
      // Must not keep the app from starting; tried again on the next launch.
      debugPrint('Flashcard docs not imported: $error\n$stackTrace');
      if (isMobile) {
        FirebaseCrashlytics.instance.recordError(error, stackTrace);
      }
    }
    if (isMobile) {
      // if (!Get.find<LocalUseCases>().didPassIntro()) {
      //   await DbHelper().replaceDatabase();
      // }

      final db = await DBHelper.openDb();

      Get.put(NotificationUseCases(NotificationRepoImpl()));

      Get.put(EventUseCases(EventRepoImpl(EventDbImpl(db))));

      Get.put(StudentUseCases(StudentRepoImpl(StudentDbImpl(db))));

      Get.put(ClassRoomUseCases(ClassRoomRepoImpl(ClassRoomDBImpl(db))));

      Get.put(ReminderUseCases(ReminderRepoImpl(ReminderDBImpl(db))));

      Get.put(ReminderUseCases(ReminderRepoImpl(ReminderDBImpl(db))));

      Get.put(ScheduleUseCases(ScheduleRepoImpl(ScheduleDBImpl(db))));
    }
  }
}

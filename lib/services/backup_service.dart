import 'dart:io';

import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:trading_discipline/data/app_database.dart';

class BackupService {
  BackupService(this._database);

  final AppDatabase _database;

  Future<void> runIfNeeded() async {
    await _database.ensureDefaults();
    final settings = await (_database.select(
      _database.appSettings,
    )).getSingle();
    final now = DateTime.now();

    if (settings.lastBackupAt != null &&
        now.difference(settings.lastBackupAt!) < const Duration(hours: 24)) {
      return;
    }

    final source = await resolveDatabaseFile();
    if (!await source.exists()) {
      await _markBackedUp(now);
      return;
    }

    await _database.customStatement('PRAGMA wal_checkpoint(FULL);');

    final backupDirectory = Directory(p.join(source.parent.path, 'backups'));
    await backupDirectory.create(recursive: true);

    final safeTimestamp = now.toIso8601String().replaceAll(':', '-');
    final backupFile = File(
      p.join(backupDirectory.path, 'discipline_backup_$safeTimestamp.sqlite'),
    );
    await source.copy(backupFile.path);

    final backups =
        backupDirectory
            .listSync()
            .whereType<File>()
            .where((file) => file.path.endsWith('.sqlite'))
            .toList()
          ..sort((a, b) => b.statSync().modified.compareTo(a.statSync().modified));

    for (final extra in backups.skip(3)) {
      await extra.delete();
    }

    await _markBackedUp(now);
  }

  Future<void> _markBackedUp(DateTime timestamp) {
    return (_database.update(
      _database.appSettings,
    )..where((tbl) => tbl.id.equals(1))).write(
      AppSettingsCompanion(
        lastBackupAt: Value(timestamp),
        updatedAt: Value(timestamp),
      ),
    );
  }
}

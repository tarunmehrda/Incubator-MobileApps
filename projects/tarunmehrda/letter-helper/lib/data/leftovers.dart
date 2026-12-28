import 'dart:io';

import '../config.dart';

/// Deletes a file or folder that was left behind. A new one is kept, because
/// its photo may still be in use.
Future<void> deleteLeftover(
  FileSystemEntity entry, {
  Duration olderThan = leftoverAge,
}) async {
  try {
    final changed = (await entry.stat()).modified;
    if (DateTime.now().difference(changed) >= olderThan) {
      await entry.delete(recursive: true);
    }
  } on FileSystemException {
    // The next start tries again. The letters must open anyway.
  }
}

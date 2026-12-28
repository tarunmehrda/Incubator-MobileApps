import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../config.dart';
import '../data/leftovers.dart';

abstract interface class PhotoPicker {
  /// Path of the photo, or null when the user changed their mind.
  Future<String?> takePhoto();
  Future<String?> choosePhoto();

  /// Android may close the app while the camera is open. This returns the
  /// photo that was taken in that case.
  Future<String?> recoverPhoto();

  /// Removes the picker's temporary copy.
  Future<void> discard(String path);
}

class PhonePhotoPicker implements PhotoPicker {
  PhonePhotoPicker({
    this.temporaryFolder = getTemporaryDirectory,
    this.keepFor = leftoverAge,
  });

  /// Where Android keeps the photos until they are discarded.
  final Future<Directory> Function() temporaryFolder;

  /// How long a photo that nobody asked for stays there.
  final Duration keepFor;

  final _picker = ImagePicker();

  @override
  Future<String?> takePhoto() => _pick(ImageSource.camera);

  @override
  Future<String?> choosePhoto() => _pick(ImageSource.gallery);

  Future<String?> _pick(ImageSource source) async =>
      (await _picker.pickImage(source: source))?.path;

  @override
  Future<String?> recoverPhoto() async {
    final photo = (await _picker.retrieveLostData()).file?.path;
    // Others stay behind when the app is closed while it reads a letter.
    await for (final entry in (await temporaryFolder()).list()) {
      if (photo == entry.path) continue;
      if (photo != null && p.isWithin(entry.path, photo)) continue;
      await deleteLeftover(entry, olderThan: keepFor);
    }
    return photo;
  }

  @override
  Future<void> discard(String path) async {
    final file = File(path);
    if (await file.exists()) await file.delete();
  }
}

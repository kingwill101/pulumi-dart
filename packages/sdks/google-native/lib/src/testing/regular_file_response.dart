// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_reference_response.dart';

/// A file or directory to install on the device before the test starts.
class const RegularFileResponse({
  /// The source file.
  required final pulumi.Input<FileReferenceResponse> content,

  /// Where to put the content on the device. Must be an absolute, allowlisted path. If the file exists, it will be replaced. The following device-side directories and any of their subdirectories are allowlisted: ${EXTERNAL_STORAGE}, /sdcard, or /storage ${ANDROID_DATA}/local/tmp, or /data/local/tmp Specifying a path outside of these directory trees is invalid. The paths /sdcard and /data will be made available and treated as implicit path substitutions. E.g. if /sdcard on a particular device does not map to external storage, the system will replace it with the external storage path prefix for that device and copy the file there. It is strongly advised to use the Environment API in app and test code to access files on the device in a portable way.
  required final pulumi.Input<String> devicePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content':
          pulumi.Input.mapInputValue<
            FileReferenceResponse,
            Map<String, dynamic>
          >(content, (value) => value.toMap()),
      'devicePath': devicePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeObjectInput(
        map['content'],
        FileReferenceResponse.fromMap,
      ),
      devicePath: pulumi.decodeInput(map['devicePath'], pulumi.decodeString),
    );
  }
}

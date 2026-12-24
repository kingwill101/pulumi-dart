// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_reference_response.dart';

/// A file or directory to install on the device before the test starts.
class const IosDeviceFileResponse({
  /// The bundle id of the app where this file lives. iOS apps sandbox their own filesystem, so app files must specify which app installed on the device.
  required final pulumi.Input<String> bundleId,

  /// The source file
  required final pulumi.Input<FileReferenceResponse> content,

  /// Location of the file on the device, inside the app's sandboxed filesystem
  required final pulumi.Input<String> devicePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleId': bundleId,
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
      bundleId: pulumi.decodeInput(map['bundleId'], pulumi.decodeString),
      content: pulumi.decodeObjectInput(
        map['content'],
        FileReferenceResponse.fromMap,
      ),
      devicePath: pulumi.decodeInput(map['devicePath'], pulumi.decodeString),
    );
  }
}

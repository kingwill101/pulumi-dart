// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobTemplateTemplateVolumeSecretItem({
  /// Integer octal mode bits to use on this file, must be a value between 01 and 0777 (octal). If 0 or not set, the Volume's default mode will be used.
  required final pulumi.Input<int> mode,

  /// The relative path of the secret in the container.
  required final pulumi.Input<String> path,

  /// The Cloud Secret Manager secret version. Can be 'latest' for the latest value or an integer for a specific version
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': mode, 'path': path, 'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeInt),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}

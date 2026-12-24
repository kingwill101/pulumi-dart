// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Source with uploaded location
class const UploadedUserSourceInfoResponse({
  /// Relative path of the storage which stores the source
  final pulumi.Input<String?>? relativePath,

  /// Type of the source uploaded
  /// Expected value is 'UploadedUserSourceInfo'.
  required final pulumi.Input<String> type,

  /// Version of the source
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'relativePath': ?relativePath,
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      relativePath: pulumi.decodeOptionalInput(
        map['relativePath'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

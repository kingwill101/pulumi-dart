// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cloud Storage bucket profile.
class const GcsProfile({
  /// The Cloud Storage bucket name.
  required final pulumi.Input<String> bucket,

  /// The root path inside the Cloud Storage bucket.
  final pulumi.Input<String?>? rootPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucket': bucket, 'rootPath': ?rootPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      rootPath: pulumi.decodeOptionalInput(
        map['rootPath'],
        pulumi.decodeString,
      ),
    );
  }
}

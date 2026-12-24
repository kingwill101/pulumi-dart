// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a Google Cloud Storage volume.
class const GCS({
  /// Remote path, either a bucket name or a subdirectory of a bucket, e.g.: bucket_name, bucket_name/subdirectory/
  final pulumi.Input<String?>? remotePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'remotePath': ?remotePath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      remotePath: pulumi.decodeOptionalInput(
        map['remotePath'],
        pulumi.decodeString,
      ),
    );
  }
}

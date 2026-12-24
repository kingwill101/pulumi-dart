// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A resource that represents a payload hosted on Google Cloud Storage.
class const GCSPayloadInfoResponse({
  /// The import job format.
  required final pulumi.Input<String> format,

  /// The payload path in Google Cloud Storage.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'format': format, 'path': path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}

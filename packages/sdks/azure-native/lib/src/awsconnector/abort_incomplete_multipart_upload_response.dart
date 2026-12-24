// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of AbortIncompleteMultipartUpload
class const AbortIncompleteMultipartUploadResponse({
  /// Specifies the number of days after which Amazon S3 stops an incomplete multipart upload.
  final pulumi.Input<int?>? daysAfterInitiation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'daysAfterInitiation': ?daysAfterInitiation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysAfterInitiation: pulumi.decodeOptionalInput(
        map['daysAfterInitiation'],
        pulumi.decodeInt,
      ),
    );
  }
}

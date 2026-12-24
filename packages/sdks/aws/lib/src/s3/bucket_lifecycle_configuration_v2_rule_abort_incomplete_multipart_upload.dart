// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketLifecycleConfigurationV2RuleAbortIncompleteMultipartUpload({
  /// Number of days after which Amazon S3 aborts an incomplete multipart upload.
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

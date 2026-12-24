// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketLifecycleConfigurationRuleAbortIncompleteMultipartUploadS3Control({
  /// Number of days after which Amazon S3 aborts an incomplete multipart upload.
  required final pulumi.Input<int> daysAfterInitiation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'daysAfterInitiation': daysAfterInitiation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysAfterInitiation: pulumi.decodeInput(
        map['daysAfterInitiation'],
        pulumi.decodeInt,
      ),
    );
  }
}

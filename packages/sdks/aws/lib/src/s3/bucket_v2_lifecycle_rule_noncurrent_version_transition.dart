// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketV2LifecycleRuleNoncurrentVersionTransition({
  /// Number of days noncurrent object versions transition.
  final pulumi.Input<int?>? days,

  /// Amazon S3 [storage class](https://docs.aws.amazon.com/AmazonS3/latest/API/API_Transition.html#AmazonS3-Type-Transition-StorageClass) to which you want the object to transition.
  required final pulumi.Input<String> storageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'days': ?days, 'storageClass': storageClass};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
      storageClass: pulumi.decodeInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
    );
  }
}

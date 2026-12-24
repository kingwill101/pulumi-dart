// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketV2LifecycleRuleNoncurrentVersionExpiration({
  /// Number of days noncurrent object versions expire.
  final pulumi.Input<int?>? days,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'days': ?days};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpacesBucketLifecycleRuleNoncurrentVersionExpiration({
  /// Specifies the number of days after which an object's non-current versions expire.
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

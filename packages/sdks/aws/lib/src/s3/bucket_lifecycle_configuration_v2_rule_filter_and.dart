// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketLifecycleConfigurationV2RuleFilterAnd({
  /// Minimum object size to which the rule applies. Value must be at least `0` if specified. Defaults to 128000 (128 KB) for all `storageClass` values unless `transitionDefaultMinimumObjectSize` specifies otherwise.
  final pulumi.Input<int?>? objectSizeGreaterThan,

  /// Maximum object size to which the rule applies. Value must be at least `1` if specified.
  final pulumi.Input<int?>? objectSizeLessThan,

  /// Prefix identifying one or more objects to which the rule applies.
  final pulumi.Input<String?>? prefix,

  /// Key-value map of resource tags. All of these tags must exist in the object's tag set in order for the rule to apply. If set, must contain at least one key-value pair.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectSizeGreaterThan': ?objectSizeGreaterThan,
      'objectSizeLessThan': ?objectSizeLessThan,
      'prefix': ?prefix,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectSizeGreaterThan: pulumi.decodeOptionalInput(
        map['objectSizeGreaterThan'],
        pulumi.decodeInt,
      ),
      objectSizeLessThan: pulumi.decodeOptionalInput(
        map['objectSizeLessThan'],
        pulumi.decodeInt,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_lifecycle_configuration_v2_rule_filter_and.dart';
import 'bucket_lifecycle_configuration_v2_rule_filter_tag.dart';

class const BucketLifecycleConfigurationV2RuleFilter({
  /// Configuration block used to apply a logical `AND` to two or more predicates. See below. The Lifecycle Rule will apply to any object matching all the predicates configured inside the `and` block.
  final pulumi.Input<BucketLifecycleConfigurationV2RuleFilterAnd?>? and,

  /// Minimum object size (in bytes) to which the rule applies.
  final pulumi.Input<int?>? objectSizeGreaterThan,

  /// Maximum object size (in bytes) to which the rule applies.
  final pulumi.Input<int?>? objectSizeLessThan,

  /// Prefix identifying one or more objects to which the rule applies. Defaults to an empty string (`""`) if not specified.
  final pulumi.Input<String?>? prefix,

  /// Configuration block for specifying a tag key and value. See below.
  final pulumi.Input<BucketLifecycleConfigurationV2RuleFilterTag?>? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'and':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLifecycleConfigurationV2RuleFilterAnd,
            Map<String, dynamic>
          >(and, (value) => value.toMap()),
      'objectSizeGreaterThan': ?objectSizeGreaterThan,
      'objectSizeLessThan': ?objectSizeLessThan,
      'prefix': ?prefix,
      'tag':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLifecycleConfigurationV2RuleFilterTag,
            Map<String, dynamic>
          >(tag, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      and: pulumi.decodeOptionalObjectInput(
        map['and'],
        BucketLifecycleConfigurationV2RuleFilterAnd.fromMap,
      ),
      objectSizeGreaterThan: pulumi.decodeOptionalInput(
        map['objectSizeGreaterThan'],
        pulumi.decodeInt,
      ),
      objectSizeLessThan: pulumi.decodeOptionalInput(
        map['objectSizeLessThan'],
        pulumi.decodeInt,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      tag: pulumi.decodeOptionalObjectInput(
        map['tag'],
        BucketLifecycleConfigurationV2RuleFilterTag.fromMap,
      ),
    );
  }
}

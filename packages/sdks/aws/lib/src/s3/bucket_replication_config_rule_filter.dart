// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_replication_config_rule_filter_and.dart';
import 'bucket_replication_config_rule_filter_tag.dart';

class const BucketReplicationConfigRuleFilter({
  /// Configuration block for specifying rule filters. This element is required only if you specify more than one filter. See and below for more details.
  final pulumi.Input<BucketReplicationConfigRuleFilterAnd?>? and,

  /// Object key name prefix that identifies subset of objects to which the rule applies. Must be less than or equal to 1024 characters in length.
  final pulumi.Input<String?>? prefix,

  /// Configuration block for specifying a tag key and value. See below.
  final pulumi.Input<BucketReplicationConfigRuleFilterTag?>? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'and':
          ?pulumi.Input.mapOptionalInputValue<
            BucketReplicationConfigRuleFilterAnd,
            Map<String, dynamic>
          >(and, (value) => value.toMap()),
      'prefix': ?prefix,
      'tag':
          ?pulumi.Input.mapOptionalInputValue<
            BucketReplicationConfigRuleFilterTag,
            Map<String, dynamic>
          >(tag, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      and: pulumi.decodeOptionalObjectInput(
        map['and'],
        BucketReplicationConfigRuleFilterAnd.fromMap,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      tag: pulumi.decodeOptionalObjectInput(
        map['tag'],
        BucketReplicationConfigRuleFilterTag.fromMap,
      ),
    );
  }
}

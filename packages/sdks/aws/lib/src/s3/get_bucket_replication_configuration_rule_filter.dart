// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_replication_configuration_rule_filter_and.dart';
import 'get_bucket_replication_configuration_rule_filter_tag.dart';

class const GetBucketReplicationConfigurationRuleFilter({
  /// Configuration block for specifying rule filters. See `and` Block below.
  required final pulumi.Input<
    List<GetBucketReplicationConfigurationRuleFilterAnd>
  >
  ands,

  /// Object key name prefix that identifies the subset of objects to which the rule applies.
  required final pulumi.Input<String> prefix,

  /// List of tags that identify a subset of objects to which the rule applies. See `tag` Block below.
  required final pulumi.Input<
    List<GetBucketReplicationConfigurationRuleFilterTag>
  >
  tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ands':
          pulumi.Input.mapInputValue<
            List<GetBucketReplicationConfigurationRuleFilterAnd>,
            List<Map<String, dynamic>>
          >(
            ands,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketReplicationConfigurationRuleFilterAnd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prefix': prefix,
      'tags':
          pulumi.Input.mapInputValue<
            List<GetBucketReplicationConfigurationRuleFilterTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketReplicationConfigurationRuleFilterTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ands: pulumi.decodeInput(
        map['ands'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketReplicationConfigurationRuleFilterAnd.fromMap,
        ),
      ),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketReplicationConfigurationRuleFilterTag.fromMap,
        ),
      ),
    );
  }
}

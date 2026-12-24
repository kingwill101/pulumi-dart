// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_replication_configuration_rule_filter_and_tag.dart';

class const GetBucketReplicationConfigurationRuleFilterAnd({
  /// Object key name prefix that identifies the subset of objects to which the rule applies.
  required final pulumi.Input<String> prefix,

  /// List of tags that identify a subset of objects to which the rule applies. See `tag` Block below.
  required final pulumi.Input<
    List<GetBucketReplicationConfigurationRuleFilterAndTag>
  >
  tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prefix': prefix,
      'tags':
          pulumi.Input.mapInputValue<
            List<GetBucketReplicationConfigurationRuleFilterAndTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketReplicationConfigurationRuleFilterAndTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketReplicationConfigurationRuleFilterAndTag.fromMap,
        ),
      ),
    );
  }
}

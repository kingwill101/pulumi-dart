// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_replication_configuration_rule.dart';

/// Result data returned by getBucketReplicationConfiguration.
class const GetBucketReplicationConfigurationResult({
  /// ARN of the bucket where Amazon S3 stores the results.
  final String? bucket,
  final String? region,

  /// ARN of the IAM role that Amazon S3 assumes when replicating objects.
  final String? role,

  /// List of configuration blocks that define the rules managing replication. See `rule` Block below.
  final List<GetBucketReplicationConfigurationRule>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'region': ?region,
      'role': ?role,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBucketReplicationConfigurationRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      role: pulumi.decodeOptional(map['role'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketReplicationConfigurationRule.fromMap,
        ),
      ),
    );
  }
}

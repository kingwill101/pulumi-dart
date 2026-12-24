// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_v2_replication_configuration_rule.dart';

class const BucketV2ReplicationConfiguration({
  /// ARN of the IAM role for Amazon S3 to assume when replicating the objects.
  required final pulumi.Input<String> role,

  /// Rules managing the replication. See `rules` Block below for details.
  required final pulumi.Input<List<BucketV2ReplicationConfigurationRule>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'role': role,
      'rules':
          pulumi.Input.mapInputValue<
            List<BucketV2ReplicationConfigurationRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  BucketV2ReplicationConfigurationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketV2ReplicationConfigurationRule.fromMap,
        ),
      ),
    );
  }
}

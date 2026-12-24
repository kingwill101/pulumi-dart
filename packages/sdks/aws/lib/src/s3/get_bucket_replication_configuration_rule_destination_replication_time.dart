// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_replication_configuration_rule_destination_replication_time_time.dart';

class const GetBucketReplicationConfigurationRuleDestinationReplicationTime({
  /// Whether Amazon S3 replicates objects created with server-side encryption using an AWS KMS key stored in KMS.
  required final pulumi.Input<String> status,

  /// Configuration block that specifies the time by which replication should be complete for all objects and operations on objects. See `time` Block below.
  required final pulumi.Input<
    List<GetBucketReplicationConfigurationRuleDestinationReplicationTimeTime>
  >
  times,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status': status,
      'times':
          pulumi.Input.mapInputValue<
            List<
              GetBucketReplicationConfigurationRuleDestinationReplicationTimeTime
            >,
            List<Map<String, dynamic>>
          >(
            times,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketReplicationConfigurationRuleDestinationReplicationTimeTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      times: pulumi.decodeInput(
        map['times'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketReplicationConfigurationRuleDestinationReplicationTimeTime
              .fromMap,
        ),
      ),
    );
  }
}

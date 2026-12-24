// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_replication_config_rule_destination_replication_time_time.dart';

class const BucketReplicationConfigRuleDestinationReplicationTime({
  /// Status of the Replication Time Control. Either `"Enabled"` or `"Disabled"`.
  required final pulumi.Input<String> status,

  /// Configuration block specifying the time by which replication should be complete for all objects and operations on objects. See below.
  required final pulumi.Input<
    BucketReplicationConfigRuleDestinationReplicationTimeTime
  >
  time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status': status,
      'time':
          pulumi.Input.mapInputValue<
            BucketReplicationConfigRuleDestinationReplicationTimeTime,
            Map<String, dynamic>
          >(time, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      time: pulumi.decodeObjectInput(
        map['time'],
        BucketReplicationConfigRuleDestinationReplicationTimeTime.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_time_value.dart';

/// Definition of Metrics
class const Metrics({
  /// A container specifying the time threshold for emitting the ``s3:Replication:OperationMissedThreshold`` event. A container specifying the time value for S3 Replication Time Control (S3 RTC) and replication metrics ``EventThreshold``.
  final pulumi.Input<ReplicationTimeValue?>? eventThreshold,

  /// Specifies whether the replication metrics are enabled.
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventThreshold':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicationTimeValue,
            Map<String, dynamic>
          >(eventThreshold, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventThreshold: pulumi.decodeOptionalObjectInput(
        map['eventThreshold'],
        ReplicationTimeValue.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}

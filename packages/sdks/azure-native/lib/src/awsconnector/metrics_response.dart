// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_time_value_response.dart';

/// Definition of Metrics
class const MetricsResponse({
  /// A container specifying the time threshold for emitting the ``s3:Replication:OperationMissedThreshold`` event. A container specifying the time value for S3 Replication Time Control (S3 RTC) and replication metrics ``EventThreshold``.
  final pulumi.Input<ReplicationTimeValueResponse?>? eventThreshold,

  /// Specifies whether the replication metrics are enabled.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventThreshold':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicationTimeValueResponse,
            Map<String, dynamic>
          >(eventThreshold, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventThreshold: pulumi.decodeOptionalObjectInput(
        map['eventThreshold'],
        ReplicationTimeValueResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}

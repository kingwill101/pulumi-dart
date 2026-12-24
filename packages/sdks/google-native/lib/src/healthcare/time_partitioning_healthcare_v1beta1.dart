// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'time_partitioning_type_healthcare_v1beta1.dart';

/// Configuration for FHIR BigQuery time-partitioned tables.
class const TimePartitioningHealthcareV1beta1({
  /// Number of milliseconds for which to keep the storage for a partition.
  final pulumi.Input<String?>? expirationMs,

  /// Type of partitioning.
  final pulumi.Input<TimePartitioningTypeHealthcareV1beta1?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationMs': ?expirationMs,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            TimePartitioningTypeHealthcareV1beta1,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationMs: pulumi.decodeOptionalInput(
        map['expirationMs'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        TimePartitioningTypeHealthcareV1beta1.fromValue,
      ),
    );
  }
}

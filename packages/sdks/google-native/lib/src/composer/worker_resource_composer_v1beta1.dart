// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for resources used by Airflow workers.
class const WorkerResourceComposerV1beta1({
  /// Optional. CPU request and limit for a single Airflow worker replica.
  final pulumi.Input<double?>? cpu,

  /// Optional. Maximum number of workers for autoscaling.
  final pulumi.Input<int?>? maxCount,

  /// Optional. Memory (GB) request and limit for a single Airflow worker replica.
  final pulumi.Input<double?>? memoryGb,

  /// Optional. Minimum number of workers for autoscaling.
  final pulumi.Input<int?>? minCount,

  /// Optional. Storage (GB) request and limit for a single Airflow worker replica.
  final pulumi.Input<double?>? storageGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': ?cpu,
      'maxCount': ?maxCount,
      'memoryGb': ?memoryGb,
      'minCount': ?minCount,
      'storageGb': ?storageGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeNumber),
      maxCount: pulumi.decodeOptionalInput(map['maxCount'], pulumi.decodeInt),
      memoryGb: pulumi.decodeOptionalInput(
        map['memoryGb'],
        pulumi.decodeNumber,
      ),
      minCount: pulumi.decodeOptionalInput(map['minCount'], pulumi.decodeInt),
      storageGb: pulumi.decodeOptionalInput(
        map['storageGb'],
        pulumi.decodeNumber,
      ),
    );
  }
}

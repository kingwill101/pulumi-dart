// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for resources used by Airflow workers.
class const WorkerResourceResponseComposerV1beta1({
  /// Optional. CPU request and limit for a single Airflow worker replica.
  required final pulumi.Input<double> cpu,

  /// Optional. Maximum number of workers for autoscaling.
  required final pulumi.Input<int> maxCount,

  /// Optional. Memory (GB) request and limit for a single Airflow worker replica.
  required final pulumi.Input<double> memoryGb,

  /// Optional. Minimum number of workers for autoscaling.
  required final pulumi.Input<int> minCount,

  /// Optional. Storage (GB) request and limit for a single Airflow worker replica.
  required final pulumi.Input<double> storageGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': cpu,
      'maxCount': maxCount,
      'memoryGb': memoryGb,
      'minCount': minCount,
      'storageGb': storageGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeNumber),
      maxCount: pulumi.decodeInput(map['maxCount'], pulumi.decodeInt),
      memoryGb: pulumi.decodeInput(map['memoryGb'], pulumi.decodeNumber),
      minCount: pulumi.decodeInput(map['minCount'], pulumi.decodeInt),
      storageGb: pulumi.decodeInput(map['storageGb'], pulumi.decodeNumber),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for resources used by Airflow schedulers.
class const SchedulerResourceResponseComposerV1beta1({
  /// Optional. The number of schedulers.
  required final pulumi.Input<int> count,

  /// Optional. CPU request and limit for a single Airflow scheduler replica.
  required final pulumi.Input<double> cpu,

  /// Optional. Memory (GB) request and limit for a single Airflow scheduler replica.
  required final pulumi.Input<double> memoryGb,

  /// Optional. Storage (GB) request and limit for a single Airflow scheduler replica.
  required final pulumi.Input<double> storageGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'cpu': cpu,
      'memoryGb': memoryGb,
      'storageGb': storageGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeNumber),
      memoryGb: pulumi.decodeInput(map['memoryGb'], pulumi.decodeNumber),
      storageGb: pulumi.decodeInput(map['storageGb'], pulumi.decodeNumber),
    );
  }
}

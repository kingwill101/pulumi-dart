// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for resources used by Airflow triggerers.
class const TriggererResourceResponseComposerV1beta1({
  /// Optional. The number of triggerers.
  required final pulumi.Input<int> count,

  /// Optional. CPU request and limit for a single Airflow triggerer replica.
  required final pulumi.Input<double> cpu,

  /// Optional. Memory (GB) request and limit for a single Airflow triggerer replica.
  required final pulumi.Input<double> memoryGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'cpu': cpu, 'memoryGb': memoryGb};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeNumber),
      memoryGb: pulumi.decodeInput(map['memoryGb'], pulumi.decodeNumber),
    );
  }
}

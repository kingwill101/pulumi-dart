// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Utilization Chart is a specific type of visualization which displays a metric classified into "Used" and "Free" buckets.
class const ReportSummaryUtilizationChartDataResponseMigrationcenterV1alpha1({
  /// Aggregate value which falls into the "Free" bucket.
  required final pulumi.Input<String> free,

  /// Aggregate value which falls into the "Used" bucket.
  required final pulumi.Input<String> used,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'free': free, 'used': used};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      free: pulumi.decodeInput(map['free'], pulumi.decodeString),
      used: pulumi.decodeInput(map['used'], pulumi.decodeString),
    );
  }
}

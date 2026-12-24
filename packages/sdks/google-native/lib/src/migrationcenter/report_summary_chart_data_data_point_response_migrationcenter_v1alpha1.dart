// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a single data point in the Chart.
class const ReportSummaryChartDataDataPointResponseMigrationcenterV1alpha1({
  /// The X-axis label for this data point.
  required final pulumi.Input<String> label,

  /// The Y-axis value for this data point.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'label': label, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}

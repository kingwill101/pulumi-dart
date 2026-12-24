// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReportSummaryGroupFindingAssetAggregateStatSoftwareInstanceDataPoint({
  /// (Output)
  /// The X-axis label for this data point.
  final pulumi.Input<String?>? label,

  /// (Output)
  /// The Y-axis value for this data point.
  final pulumi.Input<double?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'label': ?label, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeNumber),
    );
  }
}

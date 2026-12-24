// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationTableConfigColumnTooltipSetting({
  /// (Optional)
  final pulumi.Input<String?>? cellTooltipText,

  /// (Required)
  required final pulumi.Input<String> field,

  /// (Optional)
  final pulumi.Input<String?>? headerTooltipText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cellTooltipText': ?cellTooltipText,
      'field': field,
      'headerTooltipText': ?headerTooltipText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cellTooltipText: pulumi.decodeOptionalInput(
        map['cellTooltipText'],
        pulumi.decodeString,
      ),
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      headerTooltipText: pulumi.decodeOptionalInput(
        map['headerTooltipText'],
        pulumi.decodeString,
      ),
    );
  }
}

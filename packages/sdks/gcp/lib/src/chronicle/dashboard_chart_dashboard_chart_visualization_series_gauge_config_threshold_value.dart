// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationSeriesGaugeConfigThresholdValue({
  /// (Optional)
  final pulumi.Input<String?>? color,

  /// (Optional)
  final pulumi.Input<int?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'color': ?color, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      color: pulumi.decodeOptionalInput(map['color'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeInt),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationSeriesItemColorsColorValue({
  /// (Optional)
  final pulumi.Input<String?>? color,

  /// (Optional)
  final pulumi.Input<String?>? label,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'color': ?color, 'label': ?label};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      color: pulumi.decodeOptionalInput(map['color'], pulumi.decodeString),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
    );
  }
}

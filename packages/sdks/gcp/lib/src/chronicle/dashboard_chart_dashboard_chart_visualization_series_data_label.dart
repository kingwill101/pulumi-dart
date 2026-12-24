// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationSeriesDataLabel({
  /// Whether to show data label.
  final pulumi.Input<bool?>? show,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'show': ?show};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      show: pulumi.decodeOptionalInput(map['show'], pulumi.decodeBool),
    );
  }
}

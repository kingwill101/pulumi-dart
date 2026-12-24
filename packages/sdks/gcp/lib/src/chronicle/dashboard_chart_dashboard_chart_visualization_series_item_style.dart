// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationSeriesItemStyle({
  /// (Optional)
  final pulumi.Input<String?>? borderColor,

  /// (Optional)
  final pulumi.Input<int?>? borderWidth,

  /// (Optional)
  final pulumi.Input<String?>? color,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'borderColor': ?borderColor,
      'borderWidth': ?borderWidth,
      'color': ?color,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      borderColor: pulumi.decodeOptionalInput(
        map['borderColor'],
        pulumi.decodeString,
      ),
      borderWidth: pulumi.decodeOptionalInput(
        map['borderWidth'],
        pulumi.decodeInt,
      ),
      color: pulumi.decodeOptionalInput(map['color'], pulumi.decodeString),
    );
  }
}

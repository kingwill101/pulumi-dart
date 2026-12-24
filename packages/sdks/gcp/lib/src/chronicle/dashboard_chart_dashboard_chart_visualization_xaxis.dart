// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationXAxis({
  /// Possible values are: `VALUE`, `CATEGORY`, `TIME`, `LOG`.
  final pulumi.Input<String?>? axisType,

  /// (Optional)
  final pulumi.Input<String?>? displayName,

  /// (Optional)
  final pulumi.Input<int?>? max,

  /// (Optional)
  final pulumi.Input<int?>? min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'axisType': ?axisType,
      'displayName': ?displayName,
      'max': ?max,
      'min': ?min,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      axisType: pulumi.decodeOptionalInput(
        map['axisType'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeInt),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeInt),
    );
  }
}

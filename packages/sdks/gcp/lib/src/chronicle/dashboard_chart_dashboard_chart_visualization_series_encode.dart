// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationSeriesEncode({
  /// (Optional)
  final pulumi.Input<String?>? itemName,

  /// (Optional)
  final pulumi.Input<String?>? value,

  /// (Optional)
  final pulumi.Input<String?>? x,

  /// (Optional)
  final pulumi.Input<String?>? y,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'itemName': ?itemName,
      'value': ?value,
      'x': ?x,
      'y': ?y,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      itemName: pulumi.decodeOptionalInput(
        map['itemName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      x: pulumi.decodeOptionalInput(map['x'], pulumi.decodeString),
      y: pulumi.decodeOptionalInput(map['y'], pulumi.decodeString),
    );
  }
}

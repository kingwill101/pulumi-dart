// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationLegend({
  /// (Optional)
  final pulumi.Input<int?>? bottom,

  /// (Optional)
  final pulumi.Input<String?>? id,

  /// (Optional)
  final pulumi.Input<int?>? left,

  /// Possible values are: `AUTO`, `LEFT`, `RIGHT`.
  final pulumi.Input<String?>? legendAlign,

  /// Possible values are: `VERTICAL`, `HORIZONTAL`.
  final pulumi.Input<String?>? legendOrient,

  /// (Optional)
  final pulumi.Input<List<int>?>? paddings,

  /// (Optional)
  final pulumi.Input<int?>? right,

  /// (Optional)
  final pulumi.Input<bool?>? show,

  /// (Optional)
  final pulumi.Input<int?>? top,

  /// (Optional)
  final pulumi.Input<int?>? z,

  /// (Optional)
  final pulumi.Input<int?>? zLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bottom': ?bottom,
      'id': ?id,
      'left': ?left,
      'legendAlign': ?legendAlign,
      'legendOrient': ?legendOrient,
      'paddings': ?paddings,
      'right': ?right,
      'show': ?show,
      'top': ?top,
      'z': ?z,
      'zLevel': ?zLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bottom: pulumi.decodeOptionalInput(map['bottom'], pulumi.decodeInt),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      left: pulumi.decodeOptionalInput(map['left'], pulumi.decodeInt),
      legendAlign: pulumi.decodeOptionalInput(
        map['legendAlign'],
        pulumi.decodeString,
      ),
      legendOrient: pulumi.decodeOptionalInput(
        map['legendOrient'],
        pulumi.decodeString,
      ),
      paddings: pulumi.decodeOptionalInput(
        map['paddings'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      right: pulumi.decodeOptionalInput(map['right'], pulumi.decodeInt),
      show: pulumi.decodeOptionalInput(map['show'], pulumi.decodeBool),
      top: pulumi.decodeOptionalInput(map['top'], pulumi.decodeInt),
      z: pulumi.decodeOptionalInput(map['z'], pulumi.decodeInt),
      zLevel: pulumi.decodeOptionalInput(map['zLevel'], pulumi.decodeInt),
    );
  }
}

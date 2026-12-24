// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationTableConfigColumnRenderTypeSetting({
  /// Possible values are: `RENDER_TYPE_UNSPECIFIED`, `RENDER_TYPE_TEXT`, `RENDER_TYPE_ICON`, `RENDER_TYPE_ICON_AND_TEXT`.
  final pulumi.Input<String?>? columnRenderType,

  /// (Optional)
  final pulumi.Input<String?>? field,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnRenderType': ?columnRenderType,
      'field': ?field,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnRenderType: pulumi.decodeOptionalInput(
        map['columnRenderType'],
        pulumi.decodeString,
      ),
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
    );
  }
}

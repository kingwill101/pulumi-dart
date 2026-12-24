// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationGoogleMapsConfigPointSettings({
  /// (Optional)
  final pulumi.Input<String?>? color,

  /// Possible values are: `POINT_SIZE_TYPE_UNSPECIFIED`, `POINT_SIZE_TYPE_FIXED`, `POINT_SIZE_TYPE_PROPORTIONAL_TO_SIZE`.
  final pulumi.Input<String?>? pointSizeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'color': ?color, 'pointSizeType': ?pointSizeType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      color: pulumi.decodeOptionalInput(map['color'], pulumi.decodeString),
      pointSizeType: pulumi.decodeOptionalInput(
        map['pointSizeType'],
        pulumi.decodeString,
      ),
    );
  }
}

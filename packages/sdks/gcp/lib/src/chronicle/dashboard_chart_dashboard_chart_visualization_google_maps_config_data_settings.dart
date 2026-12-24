// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationGoogleMapsConfigDataSettings({
  /// (Optional)
  final pulumi.Input<String?>? countColumn,

  /// (Optional)
  final pulumi.Input<String?>? latitudeColumn,

  /// (Optional)
  final pulumi.Input<String?>? longitudeColumn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'countColumn': ?countColumn,
      'latitudeColumn': ?latitudeColumn,
      'longitudeColumn': ?longitudeColumn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      countColumn: pulumi.decodeOptionalInput(
        map['countColumn'],
        pulumi.decodeString,
      ),
      latitudeColumn: pulumi.decodeOptionalInput(
        map['latitudeColumn'],
        pulumi.decodeString,
      ),
      longitudeColumn: pulumi.decodeOptionalInput(
        map['longitudeColumn'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationGoogleMapsConfigMapPosition({
  /// (Optional)
  final pulumi.Input<bool?>? fitData,

  /// (Optional)
  final pulumi.Input<double?>? latitudeValue,

  /// (Optional)
  final pulumi.Input<double?>? longitudeValue,

  /// (Optional)
  final pulumi.Input<double?>? zoomScaleValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fitData': ?fitData,
      'latitudeValue': ?latitudeValue,
      'longitudeValue': ?longitudeValue,
      'zoomScaleValue': ?zoomScaleValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fitData: pulumi.decodeOptionalInput(map['fitData'], pulumi.decodeBool),
      latitudeValue: pulumi.decodeOptionalInput(
        map['latitudeValue'],
        pulumi.decodeNumber,
      ),
      longitudeValue: pulumi.decodeOptionalInput(
        map['longitudeValue'],
        pulumi.decodeNumber,
      ),
      zoomScaleValue: pulumi.decodeOptionalInput(
        map['zoomScaleValue'],
        pulumi.decodeNumber,
      ),
    );
  }
}

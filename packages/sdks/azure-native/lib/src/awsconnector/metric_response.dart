// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dimension_response.dart';

/// Definition of Metric
class const MetricResponse({
  /// The metric dimensions that you want to be used for the metric that the alarm will watch.
  final pulumi.Input<List<DimensionResponse>?>? dimensions,

  /// The name of the metric that you want the alarm to watch. This is a required field.
  final pulumi.Input<String?>? metricName,

  /// The namespace of the metric that the alarm will watch.
  final pulumi.Input<String?>? namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DimensionResponse>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  DimensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metricName': ?metricName,
      'namespace': ?namespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(value, DimensionResponse.fromMap),
      ),
      metricName: pulumi.decodeOptionalInput(
        map['metricName'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_dimension_response.dart';

/// The metric counter
class const MetricCounterResponse({
  /// The additional dimensions to be added to metric.
  final pulumi.Input<List<MetricDimensionResponse>?>? additionalDimensions,

  /// The dimension filter.
  final pulumi.Input<List<MetricDimensionResponse>?>? dimensionFilter,

  /// The instance from which counter should be collected.
  final pulumi.Input<String?>? instance,

  /// The counter name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalDimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricDimensionResponse>,
            List<Map<String, dynamic>>
          >(
            additionalDimensions,
            (value) =>
                pulumi.Input.encodeList<
                  MetricDimensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dimensionFilter':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricDimensionResponse>,
            List<Map<String, dynamic>>
          >(
            dimensionFilter,
            (value) =>
                pulumi.Input.encodeList<
                  MetricDimensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instance': ?instance,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalDimensions: pulumi.decodeOptionalInput(
        map['additionalDimensions'],
        (value) =>
            pulumi.decodeObjectList(value, MetricDimensionResponse.fromMap),
      ),
      dimensionFilter: pulumi.decodeOptionalInput(
        map['dimensionFilter'],
        (value) =>
            pulumi.decodeObjectList(value, MetricDimensionResponse.fromMap),
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}

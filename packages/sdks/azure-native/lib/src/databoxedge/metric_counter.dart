// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_dimension.dart';

/// The metric counter
class const MetricCounter({
  /// The additional dimensions to be added to metric.
  final pulumi.Input<List<MetricDimension>?>? additionalDimensions,

  /// The dimension filter.
  final pulumi.Input<List<MetricDimension>?>? dimensionFilter,

  /// The instance from which counter should be collected.
  final pulumi.Input<String?>? instance,

  /// The counter name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalDimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricDimension>,
            List<Map<String, dynamic>>
          >(
            additionalDimensions,
            (value) =>
                pulumi.Input.encodeList<MetricDimension, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'dimensionFilter':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricDimension>,
            List<Map<String, dynamic>>
          >(
            dimensionFilter,
            (value) =>
                pulumi.Input.encodeList<MetricDimension, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'instance': ?instance,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalDimensions: pulumi.decodeOptionalInput(
        map['additionalDimensions'],
        (value) => pulumi.decodeObjectList(value, MetricDimension.fromMap),
      ),
      dimensionFilter: pulumi.decodeOptionalInput(
        map['dimensionFilter'],
        (value) => pulumi.decodeObjectList(value, MetricDimension.fromMap),
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}

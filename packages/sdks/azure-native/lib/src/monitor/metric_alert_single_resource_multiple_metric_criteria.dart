// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_criteria.dart';

/// Specifies the metric alert criteria for a single resource that has multiple metric criteria.
class const MetricAlertSingleResourceMultipleMetricCriteria({
  /// The list of metric criteria for this 'all of' operation.
  final pulumi.Input<List<MetricCriteria>?>? allOf,

  /// specifies the type of the alert criteria.
  /// Expected value is 'Microsoft.Azure.Monitor.SingleResourceMultipleMetricCriteria'.
  required final pulumi.Input<String> odataType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allOf':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricCriteria>,
            List<Map<String, dynamic>>
          >(
            allOf,
            (value) =>
                pulumi.Input.encodeList<MetricCriteria, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'odataType': odataType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allOf: pulumi.decodeOptionalInput(
        map['allOf'],
        (value) => pulumi.decodeObjectList(value, MetricCriteria.fromMap),
      ),
      odataType: pulumi.decodeInput(map['odataType'], pulumi.decodeString),
    );
  }
}
